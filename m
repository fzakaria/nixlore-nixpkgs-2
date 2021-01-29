From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: 1.22.5 -> 1.22.4
Date: Fri, 29 Jan 2021 21:01:15 +0000
Message-ID: <111187.rc567091276@nixpkgs.nixlore.dev>
In-Reply-To: <111187.patch.910d06bb9038@nixpkgs.nixlore.dev>
References: <111187@nixpkgs.nixlore.dev> <111187.patch.910d06bb9038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111187#discussion_r567091276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> @@ -70,6 +65,9 @@ let
>        ${dart}/bin/dart --snapshot="$SNAPSHOT_PATH" --packages="$FLUTTER_TOOLS_DIR/.packages" "$SCRIPT_PATH"
>        echo "$revision" > "$STAMP_PATH"
>        echo -n "${version}" > version
> +
> +      rm -rf bin/cache/{artifacts,dart-sdk,downloads}
> +      rm -f  bin/cache/*.stamp

```suggestion
      rm -r bin/cache/{artifacts,dart-sdk,downloads}
      rm  bin/cache/*.stamp
```
