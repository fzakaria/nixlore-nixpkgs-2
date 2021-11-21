From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentabletdriver: use buildDotnetModule
Date: Sun, 21 Nov 2021 22:44:25 +0000
Message-ID: <146935.rc753865610@nixpkgs.nixlore.dev>
In-Reply-To: <146935.patch.9a0d636d7d22@nixpkgs.nixlore.dev>
References: <146935@nixpkgs.nixlore.dev> <146935.patch.9a0d636d7d22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146935#discussion_r753865610
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/opentabletdriver/update.sh b/pkgs/tools/X11/opentabletdriver/update.sh
> @@ -22,37 +16,30 @@ newDebSha256=$(nix-prefetch-url "$newDebPkgUrl")
> [...]
> -store_src="$(nix-build . -A opentabletdriver.src --no-out-link)"
> +store_src="$(nix-build -A opentabletdriver.src --no-out-link)"
>  src="$(mktemp -d /tmp/opentabletdriver-src.XXX)"
> -echo "Temp src dir: $src"
>  cp -rT "$store_src" "$src"
>  chmod -R +w "$src"
>  
>  pushd "$src"

```suggestion
cleanup() { rm -rf "$src"; }
trap cleanup EXIT
pushd "$src"
```
