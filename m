From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoxide: 0.4.1 -> 0.4.3
Date: Sun, 05 Jul 2020 01:43:42 +0000
Message-ID: <92250.rc449820910@nixpkgs.nixlore.dev>
In-Reply-To: <92250.rc449819207@nixpkgs.nixlore.dev>
References: <92250@nixpkgs.nixlore.dev> <92250.rc449819207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92250#discussion_r449820910
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zoxide/default.nix b/pkgs/tools/misc/zoxide/default.nix
> @@ -1,28 +1,31 @@
> [...]
>  , fetchFromGitHub
>  , rustPlatform
> -, withFzf ? true, fzf
> +, withFzf ? true
> +, fzf
>  }:
> -
> -rustPlatform.buildRustPackage rec {

I'm trying to stay away from `rec` as much as possible because I think it's cleaner. I seem to remember that I had (or read) a conversation about `rec` vs `let` on IRC a while back (I think it was with @adisbladis. If not, sorry for the ping), but I can't find it in my logs (it was probably in April or prior to the end of May). I believe it boiled down to `rec`-less being faster to evaluate?
