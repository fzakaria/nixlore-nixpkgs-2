From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/top-level: improve replaceRuntimeDependencies
Date: Tue, 27 Feb 2024 08:37:21 +0000
Message-ID: <257234.rc1503837167@nixpkgs.nixlore.dev>
In-Reply-To: <257234.patch.3e2ff7f42510@nixpkgs.nixlore.dev>
References: <257234@nixpkgs.nixlore.dev> <257234.patch.3e2ff7f42510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257234#discussion_r1503837167
X-GitHub-Login: dasJ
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

We could do something like `${oldBasename//|/\\|}` here to make it safe against names with pipes in them (is that even a thing?)
