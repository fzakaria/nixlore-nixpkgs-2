From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pam: assemble rules from modular configuration
Date: Mon, 09 Oct 2023 14:49:28 +0000
Message-ID: <255547.rc1350411048@nixpkgs.nixlore.dev>
In-Reply-To: <255547.patch.9d6e6e18bccb@nixpkgs.nixlore.dev>
References: <255547@nixpkgs.nixlore.dev> <255547.patch.9d6e6e18bccb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255547#discussion_r1350411048
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -460,6 +460,94 @@ let
> [...]
> +                  description = lib.mdDoc ''
> +                    Tokens that can be used to modify the specific behavior of the given PAM. Such arguments will be documented for each individual module. See `module-arguments` in {manpage}`pam.conf(5)` for details.
> +
> +                    Escaping rules for spaces and square brackets are automatically applied.
> +
> +                    {option}`settings` are automatically added as {option}`args`. It's recommended to use the {option}`settings` option whenever possible so that arguments can be overridden.
> +                  '';
> +                };

I'd favor not having this option at all. Or is there a good reason to keep it when `settings` exists?

Edit: I see there's `pam_succeed_id`'s `service = systemd-user` argument syntax, which I thought could just be a single `settings."service = systemd-user" = true`, but that would then render as `[service = systemd-user]`, which would then just be a single module argument instead of 3 separate ones. I could imagine a solution that allows individual services to have custom options to handle this better, but for now it seems okay to just have this `args` option instead.
