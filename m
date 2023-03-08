From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: natively support oidc.client_secret_path
Date: Wed, 08 Mar 2023 08:05:38 +0000
Message-ID: <217482.rc1129086419@nixpkgs.nixlore.dev>
In-Reply-To: <217482.rc1126482535@nixpkgs.nixlore.dev>
References: <217482@nixpkgs.nixlore.dev> <217482.rc1126482535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217482#discussion_r1129086419
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -441,9 +448,6 @@ in {
>            export HEADSCALE_DB_PASS="$(head -n1 ${escapeShellArg cfg.settings.db_password_file})"
>          ''}
>  
> -        ${optionalString (cfg.settings.oidc.client_secret_file != null) ''

I agree with the second approach. I will update the PR shortly.

> I am finding it hard to see the value of reading the configuration via the credential store, you will first read a unencrypted file off disk, and then put it into the systemd service runtime space. The unencrypted file will still be left on disk?

Systemd also supports reading encrypted credentials from disk. Which is just another argument to remove the systemd-specific changes from this PR.

> Currently the only advantage I see is that the original unencrypted file can potentially have root read only permission/very strict permissions? This might be good enough, but if there are not anything else, we need to check that this is the case at least.

That's exactly right. In my example all secrets can only read by root. Permissions are handled by systemd services via credentials system.
