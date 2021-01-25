From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] flutter/dart: remove non-stable versions and bump
Date: Mon, 25 Jan 2021 15:24:11 +0000
Message-ID: <109477.rc563808342@nixpkgs.nixlore.dev>
In-Reply-To: <109477.patch.d87aba56a855@nixpkgs.nixlore.dev>
References: <109477@nixpkgs.nixlore.dev> <109477.patch.d87aba56a855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109477#discussion_r563808342
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> @@ -30,47 +30,46 @@
> [...]
> +      export STAMP_PATH="$out/bin/cache/flutter_tools.stamp"
>  
> -      (cd "$FLUTTER_TOOLS_DIR" && ${dart}/bin/pub upgrade --offline)
> +      export DART_SDK_PATH="${dart}"
> +      export PUB_CACHE="${repository}"
> +
> +      pushd "$FLUTTER_TOOLS_DIR"
> +      ${dart}/bin/pub get --offline

Using `pub get` here since it works and avoids an offline warning.
