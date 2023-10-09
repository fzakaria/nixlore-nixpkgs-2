From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pam: assemble rules from modular configuration
Date: Mon, 09 Oct 2023 16:03:12 +0000
Message-ID: <255547.rc1350497124@nixpkgs.nixlore.dev>
In-Reply-To: <255547.patch.9d6e6e18bccb@nixpkgs.nixlore.dev>
References: <255547@nixpkgs.nixlore.dev> <255547.patch.9d6e6e18bccb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255547#discussion_r1350497124
X-GitHub-Login: infinisil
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

I think we can have an `order`-based implementation for now, but the current one is too unsafe, because it orders rules arbitrarily if they have the same `order` value. To make this safer, an error should be thrown in such cases, therefore requiring definitions to provide one. There also shouldn't be a default order then.

For the future: The problem of such number based orderings is that it requires a sort of centralised registry to decide which modules should use which numbers, which then doesn't work well as soon as you have third-party modules.

This is what a DAG-based ordering solves, and I agree with others that we should really have that in the future. In fact the docs here suggesting the use of other attributes `order` value is almost the same thing. Note that I have [a PR](https://github.com/NixOS/nixpkgs/pull/97392) open to add a generic DAG-based type to Nixpkgs, though I don't have the time to pick it up right now, would appreciate others to do that.
