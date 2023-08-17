From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vengi-tools: 0.0.25 -> 0.0.26
Date: Thu, 17 Aug 2023 07:18:53 +0000
Message-ID: <249381.rc1296777558@nixpkgs.nixlore.dev>
In-Reply-To: <249381.rc1296154748@nixpkgs.nixlore.dev>
References: <249381@nixpkgs.nixlore.dev> <249381.rc1296154748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249381#discussion_r1296777558
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vengi-tools/default.nix b/pkgs/applications/graphics/vengi-tools/default.nix
> @@ -92,19 +100,19 @@ stdenv.mkDerivation rec {
> [...]
>      '';
> -    homepage = "https://mgerhardy.github.io/vengi/";
> -    downloadPage = "https://github.com/mgerhardy/vengi/releases";
> -    license = [ licenses.mit licenses.cc-by-sa-30 ];
> -    maintainers = with maintainers; [ fgaz ];
> -    platforms = platforms.all;
> +    maintainers = with lib.maintainers; [ fgaz ];
> +    platforms = lib.platforms.all;

> Regarding the `with lib;`: [...]

Yes I understand that `with` is generally bad and I agree, that's why I asked specifically about `meta` (which afaik is the only place where `with` is widely accepted common practice), but your answer is about general use.

> Look, I usually do these small refactoring in PRs made by r-ryantm and only when it's a bug fixing release. I'm trying to improve the quality of `nixpkgs` piece by piece, one at a time when I have some free time. I'm also quite pragmatic, and I'm not here to convince anyone or anybody. If you don't like the changes or agree for any reason, just let me know, and I'll remove the commit immediately, and add a note in my list that I should not edit this package any more in the future.

Yes but keep the `finalAttrs` and `makeBinaryWrapper` changes, those are good.
Also I'd appreciate if you added all the packages I maintain to your list. I'd like to avoid reformats.

Please don't take this personally, we're all trying to improve nixpkgs here :)
