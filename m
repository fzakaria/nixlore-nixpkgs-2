From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dmd D compiler update
Date: Tue, 03 Aug 2021 20:56:02 +0000
Message-ID: <127932.rc682096231@nixpkgs.nixlore.dev>
In-Reply-To: <127932.patch.faebde490ed1@nixpkgs.nixlore.dev>
References: <127932@nixpkgs.nixlore.dev> <127932.patch.faebde490ed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127932#discussion_r682096231
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/sourcebuild.nix b/pkgs/development/compilers/dmd/sourcebuild.nix
> @@ -0,0 +1,168 @@
> [...]
> +  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
> +    substituteInPlace phobos/std/socket.d --replace "assert(ih.addrList[0] == 0x7F_00_00_01);" ""
> +  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    substituteInPlace phobos/std/socket.d --replace "foreach (name; names)" "names = []; foreach (name; names)"
> +  '';
> +
> +  nativeBuildInputs = [ makeWrapper unzip which gdb git ]
> +    ++ lib.optional stdenv.hostPlatform.isDarwin [ Foundation ];

```suggestion
  '' + lib.optionalString stdenv.isLinux ''
    substituteInPlace phobos/std/socket.d --replace "assert(ih.addrList[0] == 0x7F_00_00_01);" ""
  '' + lib.optionalString stdenv.isDarwin ''
    substituteInPlace phobos/std/socket.d --replace "foreach (name; names)" "names = []; foreach (name; names)"
  '';

  nativeBuildInputs = [ makeWrapper unzip which gdb git ]
    ++ lib.optional stdenv.isDarwin [ Foundation ];
```
Foundation is most likely a buildInputs.
