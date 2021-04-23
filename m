From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beekeeper-studio: init at 1.10.2
Date: Fri, 23 Apr 2021 04:25:16 +0000
Message-ID: <120291.rc618929029@nixpkgs.nixlore.dev>
In-Reply-To: <120291.patch.9b6850eeb5ac@nixpkgs.nixlore.dev>
References: <120291@nixpkgs.nixlore.dev> <120291.patch.9b6850eeb5ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120291#discussion_r618929029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/beekeeper-studio/default.nix b/pkgs/development/tools/database/beekeeper-studio/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    mv $out/share/beekeeper-studio/*.so $out/lib/
> +
> +    ln -s $out/share/beekeeper-studio/beekeeper-studio-bin $out/bin/beekeeper-studio
> +    sed -i 's|\/opt\/Beekeeper Studio|'$out'/bin|g' $out/share/applications/beekeeper-studio.desktop
> +  '';
> +
> +  preFixup = ''
> +    wrapProgram "$out/bin/beekeeper-studio" --prefix LD_LIBRARY_PATH : ${runtimeLibs}

```suggestion
    wrapProgram "$out/bin/beekeeper-studio" --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
    curl
    glibc
    libudev0-shim
    nghttp2
    openssl
    stdenv.cc.cc
  ]}
```
