From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/top-level: improve replaceRuntimeDependencies
Date: Tue, 27 Feb 2024 17:49:47 +0000
Message-ID: <257234.rc1504702584@nixpkgs.nixlore.dev>
In-Reply-To: <257234.rc1503837167@nixpkgs.nixlore.dev>
References: <257234@nixpkgs.nixlore.dev> <257234.rc1503837167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257234#discussion_r1504702584
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/replace-direct-dependencies.nix b/pkgs/build-support/replace-direct-dependencies.nix
> @@ -0,0 +1,41 @@
> [...]
> +            oldBasename="$(basename "$1")"
> +            newBasename="$(basename "$2")"
> +            shift 2
> +            if [ ''${#oldBasename} -ne ''${#newBasename} ]; then
> +                echo "cannot rewrite $oldBasename to $newBasename: length does not math" >&2
> +                exit 1
> +            fi
> +            echo "s|$oldBasename|$newBasename|g" >> rewrite.sed

Store path names cannot contain pipes: https://github.com/NixOS/nix/blob/8a8172cd2b5ef2f6dd2d9673a6379447d780ff17/src/libstore/path.cc#L26-L31
