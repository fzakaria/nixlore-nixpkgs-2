From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] flutter/dart: remove non-stable versions and bump
Date: Mon, 25 Jan 2021 14:10:33 +0000
Message-ID: <109477.rc563750561@nixpkgs.nixlore.dev>
In-Reply-To: <109477.rc563691902@nixpkgs.nixlore.dev>
References: <109477@nixpkgs.nixlore.dev> <109477.rc563691902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109477#discussion_r563750561
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/repository.nix b/pkgs/development/compilers/flutter/repository.nix
> @@ -0,0 +1,23 @@
> [...]
> +  buildInputs = [ dart ];
> +
> +  buildPhase = ''
> +    export PUB_CACHE="$out"
> +    export FLUTTER_ROOT="$(pwd)"
> +    export FLUTTER_TOOLS_DIR="$FLUTTER_ROOT/packages/flutter_tools"
> +
> +    (cd "$FLUTTER_TOOLS_DIR" && ${dart}/bin/pub get)

Actually in this case we don't need to go back to the original directory, so I did only the `pushd` part. But in the `flutter.nix`  did both since it express the intention better.
