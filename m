From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cached-nix-shell: 0.1.3 -> 0.1.4
Date: Sun, 29 Nov 2020 04:45:47 +0000
Message-ID: <94567.rc532154926@nixpkgs.nixlore.dev>
In-Reply-To: <94567.patch.af59cc5d51e4@nixpkgs.nixlore.dev>
References: <94567@nixpkgs.nixlore.dev> <94567.patch.af59cc5d51e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94567#discussion_r532154926
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/cached-nix-shell/default.nix b/pkgs/tools/nix/cached-nix-shell/default.nix
> @@ -28,16 +28,9 @@ in rustPlatform.buildRustPackage rec {
> [...]
>  
> -  postInstall = ''
> -    mkdir -p $out/lib $out/share/cached-nix-shell $out/share/man/man1 $out/var/empty
> -    cp $releaseDir/build/cached-nix-shell-*/out/trace-nix.so $out/lib
> -    cp rcfile.sh $out/share/cached-nix-shell/rcfile.sh
> -    cp cached-nix-shell.1 $out/share/man/man1
> -  '';
> +  postInstall = "make -f nix/Makefile post-install";

```suggestion
  postInstall = ''
    make -f nix/Makefile post-install
  '';
```
