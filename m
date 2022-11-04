From: "LongerHV" <LongerHV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sumneko-lua-language-server: fallback to `~/.cache` if `$XDG_CACHE_HOME` is not defined
Date: Fri, 04 Nov 2022 17:07:20 +0000
Message-ID: <199330.rc1014274790@nixpkgs.nixlore.dev>
In-Reply-To: <199330.patch.0a45dc342eb0@nixpkgs.nixlore.dev>
References: <199330@nixpkgs.nixlore.dev> <199330.patch.0a45dc342eb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199330#discussion_r1014274790
X-GitHub-Login: LongerHV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sumneko-lua-language-server/default.nix b/pkgs/development/tools/sumneko-lua-language-server/default.nix
> @@ -65,6 +65,7 @@ stdenv.mkDerivation rec {
>  
>      makeWrapper "$out"/share/lua-language-server/bin/lua-language-server \
>        $out/bin/lua-language-server \
> +      --run 'export XDG_CACHE_HOME="''${XDG_CACHE_HOME:-$HOME/.cache}"' \

You can use `--set-default` instead of `--run export ...`
```bash
--set-default XDG_CACHE_HOME \$HOME/.cache
```
