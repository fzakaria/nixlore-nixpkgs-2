From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023.10.19
Date: Sat, 26 Aug 2023 20:37:44 +0000
Message-ID: <251465.rc1306563048@nixpkgs.nixlore.dev>
In-Reply-To: <251465.r1597043562@nixpkgs.nixlore.dev>
References: <251465@nixpkgs.nixlore.dev> <251465.r1597043562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251465#discussion_r1306563048
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vcpkg-tool/default.nix b/pkgs/development/tools/vcpkg-tool/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    "-DVCPKG_DEPENDENCY_EXTERNAL_FMT=ON"
> +    "-DVCPKG_DEPENDENCY_CMAKERC=ON"
> +  ];
> +
> +  postFixup = ''
> +    # add the runtime dependencies to the PATH
> +    wrapProgram $out/bin/vcpkg --prefix PATH ${lib.makeBinPath runtimeDeps}
> +  '';

```suggestion
  postFixup = let
  # These are the most common binaries used by vcpkg
  # Extra binaries can be added via overlay when needed
  runtimeDeps = [
    cacert
    cmake
    git
    gzip
    meson
    ninja
    openssh
    python3
    zip
    zstd
  ];
in ''
  wrapProgram $out/bin/vcpkg --prefix PATH ${lib.makeBinPath runtimeDeps}
'';
```
