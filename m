From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcan.arcan: 0.6.1 -> 0.6.1.1
Date: Sun, 15 May 2022 01:15:02 +0000
Message-ID: <173056.rc873092328@nixpkgs.nixlore.dev>
In-Reply-To: <173056.rc873072382@nixpkgs.nixlore.dev>
References: <173056@nixpkgs.nixlore.dev> <173056.rc873072382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173056#discussion_r873092328
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/arcan/arcan/default.nix b/pkgs/desktops/arcan/arcan/default.nix
> @@ -48,13 +48,13 @@
> [...]
> +  version = "0.6.1.1";
>  
>    src = fetchFromGitHub {
>      owner = "letoram";
>      repo = "arcan";
>      rev = version;
> -    hash = "sha256-2do4+6KB0AAcJk22mN0IA/e/bPaeGipLjI4RSTPqLBg=";
> +    sha256 = "1xxx4k7007ljn0r4f6bhhksharc7y8qgxfhdrjq76v46482mmlpr";

Personal preference. However `hash` is more general and future-proof, because this can be changed in the future if a better hash algorithm is discovered and implemented.
Indeed NetBSD pkgsrc is now using BLAKE2s.

This way I suggest to use `hash` always (and report when it does not work for some obscure reason).
