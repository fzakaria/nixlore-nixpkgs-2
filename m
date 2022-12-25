From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-monitored: init + nixos module
Date: Sun, 25 Dec 2022 19:01:19 +0000
Message-ID: <207108.rc1056987994@nixpkgs.nixlore.dev>
In-Reply-To: <207108.patch.b78d0ea9084f@nixpkgs.nixlore.dev>
References: <207108@nixpkgs.nixlore.dev> <207108.patch.b78d0ea9084f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207108#discussion_r1056987994
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nix-monitored/default.nix b/pkgs/tools/nix/nix-monitored/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    ln -s $out/bin/nix $out/bin/nix-build
> +    ln -s $out/bin/nix $out/bin/nix-shell
> +    ls ${nix} | while read d; do
> +      [ -e "$out/$d" ] || ln -s ${nix}/$d $out/$d
> +    done
> +    ls ${nix}/bin | while read b; do
> +      [ -e $out/bin/$b ] || ln -s ${nix}/bin/$b $out/bin/$b
> +    done

shellcheck will complain about. The better way is to do the following:
Also we don't need to check if the file exist if we iterate over all existing files.

```suggestion
    for file in ${nix}; do
      ln -s ${nix}/$file $out/$file
    done
    for file in ${nix}/bin; do
      ln -s ${nix}/bin/$file $out/bin/$file
    done
```
Also this sounds like an ideal usecase for xorg.lndir which creates nested symlink structures.
