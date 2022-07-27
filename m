From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: add 'backups.package' option to override the restic package
Date: Wed, 27 Jul 2022 15:57:43 +0000
Message-ID: <183028.rc931238704@nixpkgs.nixlore.dev>
In-Reply-To: <183028.patch.dfa3f7e414be@nixpkgs.nixlore.dev>
References: <183028@nixpkgs.nixlore.dev> <183028.patch.dfa3f7e414be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183028#discussion_r931238704
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -222,6 +222,13 @@ in
> [...]
>            '';
>          };
> +
> +        package = mkOption {
> +          default = pkgs.restic;
> +          defaultText = literalExpression "pkgs.restic";
> +          type = types.package;
> +          description = "Restic package to use.";

```suggestion
          type = types.package;
          default = pkgs.restic;
          defaultText = literalExpression "pkgs.restic";
          description = ''
            Restic package to use.
          '';
```
