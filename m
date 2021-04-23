From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bloomrpc: init at 1.5.3
Date: Fri, 23 Apr 2021 04:23:37 +0000
Message-ID: <120292.rc618928619@nixpkgs.nixlore.dev>
In-Reply-To: <120292.patch.587153dba9c3@nixpkgs.nixlore.dev>
References: <120292@nixpkgs.nixlore.dev> <120292.patch.587153dba9c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120292#discussion_r618928619
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bloomrpc/default.nix b/pkgs/development/web/bloomrpc/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    mv $out/share/bloomrpc/*.so $out/lib/
> +
> +    ln -s $out/share/bloomrpc/bloomrpc $out/bin/bloomrpc
> +    sed -i 's|\/opt\/BloomRPC|'$out'/bin|g' $out/share/applications/bloomrpc.desktop
> +  '';
> +
> +  preFixup = ''
> +    wrapProgram "$out/bin/bloomrpc" --prefix LD_LIBRARY_PATH : ${runtimeLibs}

```suggestion
    wrapProgram "$out/bin/bloomrpc" --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
    curl
    glibc
    libudev0-shim
    nghttp2
    openssl
    stdenv.cc.cc
  ]}
```
