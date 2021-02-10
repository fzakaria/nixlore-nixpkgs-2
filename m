From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vapoursynth: add withPlugins interface
Date: Wed, 10 Feb 2021 22:23:11 +0000
Message-ID: <110365.rc574120513@nixpkgs.nixlore.dev>
In-Reply-To: <110365.patch.c373e6ddb267@nixpkgs.nixlore.dev>
References: <110365@nixpkgs.nixlore.dev> <110365.patch.c373e6ddb267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110365#discussion_r574120513
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vapoursynth/default.nix b/pkgs/development/libraries/vapoursynth/default.nix
> @@ -42,6 +47,60 @@ stdenv.mkDerivation rec {
> [...]
> +            --add-needed libvapoursynth-nix-plugins${ext}
> +        chmod -w $out/lib/libvapoursynth${ext}
> +
> +        rm -r $out/bin
> +        makeWrapper ${vapoursynth}/bin/vspipe $out/bin/vspipe \
> +            --prefix LD_LIBRARY_PATH : $out/lib \
> +            --prefix PYTHONPATH : $out/${python3.sitePackages}
> +      '';

```suggestion
    runCommand "${vapoursynth.name}-with-plugins" {
      nativeBuildInputs = [ makeWrapper ];
    } ''
      mkdir -p \
        $out/bin \
        $out/lib/pkgconfig \
        $out/lib/vapoursynth \
        $out/${python3.sitePackages}

      for textFile in \
          lib/pkgconfig/vapoursynth{,-script}.pc \
          lib/libvapoursynth.la \
          lib/libvapoursynth-script.la \
          ${python3.sitePackages}/vapoursynth.la
      do
          substitute ${vapoursynth}/$textFile $out/$textFile \
              --replace "${vapoursynth}" "$out"
      done

      for binaryFile in \
          lib/libvapoursynth${ext} \
          lib/libvapoursynth-script${ext}.0.0.0
      do
        old_rpath=$(patchelf --print-rpath ${vapoursynth}/$binaryFile)
        new_rpath="$old_rpath:$out/lib"
        patchelf \
            --set-rpath "$new_rpath" \
            --output $out/$binaryFile \
            ${vapoursynth}/$binaryFile
        patchelf \
            --add-needed libvapoursynth-nix-plugins${ext} \
            $out/$binaryFile
      done

      for binaryFile in \
          ${python3.sitePackages}/vapoursynth${ext} \
          bin/.vspipe-wrapped
      do
          old_rpath=$(patchelf --print-rpath ${vapoursynth}/$binaryFile)
          new_rpath="''${old_rpath//"${vapoursynth}"/"$out"}"
          patchelf \
              --set-rpath "$new_rpath" \
              --output $out/$binaryFile \
              ${vapoursynth}/$binaryFile
      done

      ln -s \
          ${pluginLoader}/lib/libvapoursynth-nix-plugins${ext} \
          $out/lib/libvapoursynth-nix-plugins${ext}
      ln -s ${vapoursynth}/include $out/include
      ln -s ${vapoursynth}/lib/vapoursynth/* $out/lib/vapoursynth
      ln -s \
          libvapoursynth-script${ext}.0.0.0 \
          $out/lib/libvapoursynth-script${ext}
      ln -s \
          libvapoursynth-script${ext}.0.0.0 \
          $out/lib/libvapoursynth-script${ext}.0

      makeWrapper $out/bin/.vspipe-wrapped $out/bin/vspipe \
          --prefix PYTHONPATH : $out/${python3.sitePackages}
    '';
```

I think having to wrap vspipe (with LD_LIBRARY_PATH) shows that this solution was actually incomplete. Any other binary depending on libvapoursynth-script would have to be wrapped in this way, but this change shouldn't require changes in other packages.

I think this new build gets replaces all the vapoursynth references now.
Edit: ...But it doesn't use `pythonEnvironment` anymore. I'll leave that to you to add, since I don't understand how it works.
