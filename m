From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: add 'backups.package' option to override the restic package
Date: Wed, 27 Jul 2022 17:47:09 +0000
Message-ID: <183028.rc931339563@nixpkgs.nixlore.dev>
In-Reply-To: <183028.patch.d87db50c5e65@nixpkgs.nixlore.dev>
References: <183028@nixpkgs.nixlore.dev> <183028.patch.d87db50c5e65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183028#discussion_r931339563
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/restic.nix b/nixos/tests/restic.nix
> @@ -63,6 +63,12 @@ import ./make-test-python.nix (
>                inherit repository passwordFile;
>                pruneOpts = [ "--keep-last 1" ];
>              };
> +            custompackage = {
> +              inherit repository passwordFile paths;
> +              package = pkgs.writeShellScriptBin "restic" ''
> +                echo "$@" >> /tmp/fake-restic.log;
> +                '';

```suggestion
              '';
```
