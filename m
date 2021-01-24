From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] flutter/dart: remove non-stable versions and bump
Date: Sun, 24 Jan 2021 12:38:04 +0000
Message-ID: <109477.rc563286312@nixpkgs.nixlore.dev>
In-Reply-To: <109477.patch.d87aba56a855@nixpkgs.nixlore.dev>
References: <109477@nixpkgs.nixlore.dev> <109477.patch.d87aba56a855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109477#discussion_r563286312
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> @@ -30,47 +31,47 @@
> [...]
>  
>        local revision="$(cd "$FLUTTER_ROOT"; git rev-parse HEAD)"
>        ${dart}/bin/dart --snapshot="$SNAPSHOT_PATH" --packages="$FLUTTER_TOOLS_DIR/.packages" "$SCRIPT_PATH"
>        echo "$revision" > "$STAMP_PATH"
>        echo -n "${version}" > version
> -
> -      rm -rf bin/cache/{artifacts,dart-sdk,downloads}
> -      rm -f  bin/cache/*.stamp

Not really needed since those paths were not in `$out`.
