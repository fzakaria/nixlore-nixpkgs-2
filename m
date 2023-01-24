From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 19:51:18 +0000
Message-ID: <212328.rc1085847572@nixpkgs.nixlore.dev>
In-Reply-To: <212328@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085847572
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/default.nix b/pkgs/development/libraries/flutter-engine/default.nix
> @@ -0,0 +1,283 @@
> [...]
> +          echo "Building impellerc"
> +          ninja impellerc "''${flagsArray[@]}"
> +          patchelf --set-interpreter ${stdenv.cc.libc}/lib/${interpreter} impellerc
> +          echo "Building Flutter Engine library"
> +          ninja flutter_engine_library "''${flagsArray[@]}"
> +          echo "Building icudtl.dat"
> +          ninja icudtl.dat "''${flagsArray[@]}"
> +          ninja flutter_embedder.h "''${flagsArray[@]}"

refactor

```sh
          for target in flatc blobcat gen_snapshot etc etc; do
            echo "Building $target"
            ninja $target "''${flagsArray[@]}"
          done
```
