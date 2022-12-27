From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mir: init at 2.11.0
Date: Tue, 27 Dec 2022 15:56:57 +0000
Message-ID: <207534.rc1057758735@nixpkgs.nixlore.dev>
In-Reply-To: <207534.rc1057359074@nixpkgs.nixlore.dev>
References: <207534@nixpkgs.nixlore.dev> <207534.rc1057359074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207534#discussion_r1057758735
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mir/default.nix b/pkgs/servers/mir/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +    # Fix server-platform install path
> +    substituteInPlace src/platforms/CMakeLists.txt \
> +      --replace "\''${CMAKE_INSTALL_PREFIX}/\''${CMAKE_INSTALL_LIBDIR}/mir/server-platform" "\''${CMAKE_INSTALL_LIBDIR}/mir/server-platform"
> +  '';
> +
> +  nativeBuildInputs = [
> +    cmake
> +    doxygen

Adding `libxslt` to `nativeBuildInputs` and
```nix
buildFlags = [ "all" "doc" ];
```

will build & install the documentation.

![Bildschirmfoto von 2022-12-27 16-54-56](https://user-images.githubusercontent.com/23431373/209690520-37825291-69ab-435e-94a1-c1b882f140fa.png)
