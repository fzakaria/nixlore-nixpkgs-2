From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vengi-tools: 0.0.25 -> 0.0.26
Date: Wed, 16 Aug 2023 16:32:00 +0000
Message-ID: <249381.rc1296166211@nixpkgs.nixlore.dev>
In-Reply-To: <249381.rc1296154748@nixpkgs.nixlore.dev>
References: <249381@nixpkgs.nixlore.dev> <249381.rc1296154748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249381#discussion_r1296166211
X-GitHub-Login: drupol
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

I understand.

Regarding the `with lib;`:

There are several compelling reasons to avoid using a `with` statement.

Firstly, employing such a statement imports all the functions from `lib` into the current scope. This can potentially cloud your code's clarity and lead to confusion. A more preferable alternative would be using a targeted statement like `inherit (lib) abc def;` which enhances the readability of your code. This way, you can accurately trace the origin of each function.

Secondly, a `with` statement could interfere with your Language Server Protocol (LSP) and break static analysis at some point. Given that the entire `lib` scope is imported, your LSP might struggle to pinpoint the sources of various functions, resulting in a poor development experience.

There are additional considerations regarding this topic that fall outside my expertise, but I encourage you to post this question on discourse for a more comprehensive discussion.

You can find a very good article about that on [nix.dev](https://nix.dev/recipes/best-practices#with-scopes).

There is also this RFC: https://github.com/r-burns/nixos-rfcs/blob/rfc-inherit-as-list/rfcs/0110-inherit-as-list.md

Regarding the attributes sorting:

Having attributes sorted facilitate finding them when looking for them.
Also, this is usually what I recommend in all the PRs that I'm reviewing.
And this is mimicking the behaviour of the nix language by default.
Obviously these changes were not mandatory, but since I was reformatting the file, I took the liberty to sort them properly within the commit.

Look, I usually do these small refactoring in PRs made by r-ryantm and only when it's a bug fixing release. I'm trying to improve the quality of `nixpkgs` piece by piece, one at a time when I have some free time. I'm also quite pragmatic, and I'm not here to convince anyone or anybody. If you don't like the changes or agree for any reason, just let me know, and I'll remove the commit immediately, and add a note in my list that I should not edit this package any more in the future.
