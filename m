From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] translatelocally: update, fix aarch64, add model pkgs
Date: Tue, 12 Dec 2023 06:27:03 +0000
Message-ID: <258261.rc1423481540@nixpkgs.nixlore.dev>
In-Reply-To: <258261.patch.3f9ea3227961@nixpkgs.nixlore.dev>
References: <258261@nixpkgs.nixlore.dev> <258261.patch.3f9ea3227961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258261#discussion_r1423481540
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/translatelocally-models/default.nix b/pkgs/misc/translatelocally-models/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +        sha256 = checksum;
> +      };
> +      dontUnpack = true;
> +
> +      installPhase = ''
> +        TARGET="$out/share/translateLocally/models"
> +        mkdir -p "$TARGET"
> +        tar -xzf "$src" -C "$TARGET"

There is a shell file in there which won't work, and it's not even consistently marked executable in all languages. This avoids patching its shebang and in turn allow the official nix cache to deduplicate/hardlink the outputs which gets rebuilt everytime `stdenvNoCC` is updated more effectively.

```suggestion
        tar -xzf "$src" -C "$TARGET"
        find "$out" -type f -exec chmod -x {} +
```
