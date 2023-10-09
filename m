From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pam: assemble rules from modular configuration
Date: Mon, 09 Oct 2023 16:05:39 +0000
Message-ID: <255547.rc1350500077@nixpkgs.nixlore.dev>
In-Reply-To: <255547.patch.9d6e6e18bccb@nixpkgs.nixlore.dev>
References: <255547@nixpkgs.nixlore.dev> <255547.patch.9d6e6e18bccb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255547#discussion_r1350500077
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -460,6 +460,94 @@ let
> [...]
> +                  type = types.bool;
> +                  default = true;
> +                  description = lib.mdDoc ''
> +                    Whether this rule is added to the PAM service config file.
> +                  '';
> +                };
> +                order = mkOption {
> +                  type = types.int;

Here's an idea to avoid the problem of not reserving enough space between rules :)
```suggestion
                  type = types.float;
```
