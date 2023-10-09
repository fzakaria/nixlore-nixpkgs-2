From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pam: assemble rules from modular configuration
Date: Mon, 09 Oct 2023 18:13:50 +0000
Message-ID: <255547.rc1350646379@nixpkgs.nixlore.dev>
In-Reply-To: <255547.rc1350411048@nixpkgs.nixlore.dev>
References: <255547@nixpkgs.nixlore.dev> <255547.rc1350411048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255547#discussion_r1350646379
X-GitHub-Login: Majiir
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

`args` is a must-have because that's the contract exposed to PAMs. The string formatting rules apply to all modules. `settings` is an optional abstraction we put on top because it makes modifying the configuration quite nice in Nix.

I had tried combining them by allowing `settings."service = systemd-user" = true` to render without the whitespace escaping. This worked for that example, but it doesn't work when there are store paths in the string. Splitting `args` and `settings` turned out to be more natural.
