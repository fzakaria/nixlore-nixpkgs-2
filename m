From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: natively support oidc.client_secret_path
Date: Mon, 06 Mar 2023 14:33:21 +0000
Message-ID: <217482.rc1126503743@nixpkgs.nixlore.dev>
In-Reply-To: <217482.rc1126482535@nixpkgs.nixlore.dev>
References: <217482@nixpkgs.nixlore.dev> <217482.rc1126482535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217482#discussion_r1126503743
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

Honestly, I did not notice the option was renamed. I can mark `client_secret_file` as replaced, and nudge users to `client_secret_file`.

However, that way there will be "action by the distance": it will look like the user is configuring a headscale option; but that option will be replaced behind their back by NixOS module.

Thinking about it, I am more inclined to move it out of `settings`, so the users have some expectation that the option will be interpreted by Nix.
