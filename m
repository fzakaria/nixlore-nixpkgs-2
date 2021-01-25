From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] flutter/dart: remove non-stable versions and bump
Date: Mon, 25 Jan 2021 12:37:42 +0000
Message-ID: <109477.rc563691477@nixpkgs.nixlore.dev>
In-Reply-To: <109477.patch.d87aba56a855@nixpkgs.nixlore.dev>
References: <109477@nixpkgs.nixlore.dev> <109477.patch.d87aba56a855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109477#discussion_r563691477
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> @@ -30,47 +30,44 @@
> [...]
> +      export FLUTTER_ROOT="$(pwd)"
> +      export FLUTTER_TOOLS_DIR="$FLUTTER_ROOT/packages/flutter_tools"
> +      export SCRIPT_PATH="$FLUTTER_TOOLS_DIR/bin/flutter_tools.dart"
>  
> -      HOME=../.. # required for pub upgrade --offline, ~/.pub-cache
> -                 # path is relative otherwise it's replaced by /build/flutter
> +      mkdir -p "$out/bin/cache"
> +      export SNAPSHOT_PATH="$out/bin/cache/flutter_tools.snapshot"

Just a note: Quotes are not really required because $out can't contain any character which needs quoting.
