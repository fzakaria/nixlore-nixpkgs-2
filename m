From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] flutter/dart: remove non-stable versions and bump
Date: Mon, 25 Jan 2021 12:38:23 +0000
Message-ID: <109477.rc563691902@nixpkgs.nixlore.dev>
In-Reply-To: <109477.patch.5f72a823deea@nixpkgs.nixlore.dev>
References: <109477@nixpkgs.nixlore.dev> <109477.patch.5f72a823deea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109477#discussion_r563691902
X-GitHub-Login: SuperSandro2000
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

I am not sure if this causes issues in nixpkgs.

```suggestion
    pushd "$FLUTTER_TOOLS_DIR"
    ${dart}/bin/pub get
    popd
```
