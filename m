From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pam: assemble rules from modular configuration
Date: Tue, 10 Oct 2023 03:39:27 +0000
Message-ID: <255547.rc1351347855@nixpkgs.nixlore.dev>
In-Reply-To: <255547.rc1350497124@nixpkgs.nixlore.dev>
References: <255547@nixpkgs.nixlore.dev> <255547.rc1350497124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255547#discussion_r1351347855
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -460,6 +460,94 @@ let
> [...]
> +
> +                    ::: {.warning}
> +                    The `order` values for the built-in rules are subject to change. If you assign a constant value to this option, a system update could silently reorder your rule. You could be locked out of your system, or your system could be left wide open. If you must use this option, set it to a relative offset from another rule's `order` value:
> +
> +                    ```nix
> +                    {
> +                      security.pam.services.login.types.auth.rules.foo.order =
> +                        config.security.pam.services.login.types.auth.rules.unix.order + 1;

Removed the default order and added a check for equal order values in ee5dd1dd40fa77339898580bb614db920b5af46d.
