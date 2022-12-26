From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shipwright: init at 7.0.2
Date: Mon, 26 Dec 2022 17:30:42 +0000
Message-ID: <207770.rc1057304903@nixpkgs.nixlore.dev>
In-Reply-To: <207770.patch.02ea919a89de@nixpkgs.nixlore.dev>
References: <207770@nixpkgs.nixlore.dev> <207770.patch.02ea919a89de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207770#discussion_r1057304903
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shipwright/default.nix b/pkgs/games/shipwright/default.nix
> @@ -0,0 +1,203 @@
> [...]
> +    cp soh.elf $out/lib
> +    ${lib.optionalString enableOotRom "cp oot.otr $out/lib"}
> +    ${lib.optionalString enableOotMqRom "cp oot-mq.otr $out/lib"}
> +    cp ../../OTRExporter/assets/ship_of_harkinian/icons/gSohIcon.png $out/share/pixmaps/soh.png
> +    ls -R ../.. | grep gSohIcon
> +    # oot.otr needs to be in the same directory as soh itself
> +    makeWrapper $out/lib/soh.elf $out/bin/soh \
> +      --chdir "$out/lib"

Using `makeWrapper` seems a bit overkill, this could just be a symlink. It maybe also makes sense to use `$out/share` instead for the blobs?
```suggestion
    # oot.otr needs to be in the same directory as the executable
    ln -s $out/lib/soh.elf $out/bin/soh
```
