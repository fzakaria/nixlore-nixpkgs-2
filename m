From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pam: assemble rules from modular configuration
Date: Tue, 10 Oct 2023 02:46:13 +0000
Message-ID: <255547.rc1351240468@nixpkgs.nixlore.dev>
In-Reply-To: <255547.rc1350500077@nixpkgs.nixlore.dev>
References: <255547@nixpkgs.nixlore.dev> <255547.rc1350500077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255547#discussion_r1351240468
X-GitHub-Login: Majiir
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

:laughing: That is clever, but I prefer our security infrastructure not rely on floating point comparisons. I will increase the integer spacing. Even if someone needs to add hundreds of rules (unlikely!) they can use `include`/`substack` controls.
