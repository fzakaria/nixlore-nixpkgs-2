From: "kradalby" <kradalby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: natively support oidc.client_secret_path
Date: Wed, 08 Mar 2023 07:55:43 +0000
Message-ID: <217482.rc1129078274@nixpkgs.nixlore.dev>
In-Reply-To: <217482.rc1126482535@nixpkgs.nixlore.dev>
References: <217482@nixpkgs.nixlore.dev> <217482.rc1126482535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217482#discussion_r1129078274
X-GitHub-Login: kradalby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -441,9 +448,6 @@ in {
>            export HEADSCALE_DB_PASS="$(head -n1 ${escapeShellArg cfg.settings.db_password_file})"
>          ''}
>  
> -        ${optionalString (cfg.settings.oidc.client_secret_file != null) ''

Ok, I am not sure if this makes too much sense now that `client_secret_path` is in headscale.

We have a couple of options here (please tell me I am wrong if I am, this is still a bit confusing):

1. Have **two** options: `settings.oidc.client_secret_path` exposed straight into the config and `settings.oidc.client_secret_file`, which should be renamed out of settings to be NixOS _and_ systemd specific. If you give a path to `settings.oidc.client_secret_path` it will just put it in the config, and allow headscale to use it.

If you pass an option to the "new/renamed" option, it will read it into the credential store and give it to headscale via the new path. These options are mutual exclusive.

2. Remove `settings.oidc.client_secret_file` and this yanky secret reading and only let headscale handle `settings.oidc.client_secret_path` itself. No use of systemd cred store.

For simplicity, I think option 2 is the most appealing, allowing us to remove a NixOS specific config option and custom logic.

I am finding it hard to see the value of reading the configuration via the credential store, you will first read a unencrypted file off disk, and then put it into the systemd service runtime space. The unencrypted file will still be left on disk?

Currently the only advantage I see is that the original unencrypted file can potentially have root read only permission/very strict permissions? This might be good enough, but if there are not anything else, we need to check that this is the case at least.

Happy to be convinced, this was a bit to take in.
