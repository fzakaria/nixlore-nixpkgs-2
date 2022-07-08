From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Shell updates
Date: Fri, 08 Jul 2022 01:10:52 +0000
Message-ID: <180418.rc916382476@nixpkgs.nixlore.dev>
In-Reply-To: <180418.rc915450120@nixpkgs.nixlore.dev>
References: <180418@nixpkgs.nixlore.dev> <180418.rc915450120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180418#discussion_r916382476
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/oh-my-fish/default.nix b/pkgs/shells/fish/oh-my-fish/default.nix
> @@ -2,26 +2,24 @@
> [...]
>  , fish
> -, bash
>  , runtimeShell
>  , writeShellScript
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

Personal taste. 
I believe `rec` should be deprecated (https://nix.dev/anti-patterns/language#rec-expression), and now that this style of recursive attributes is supported, I am using it instead.
It is more clear than the `let ... in` that the article linked above suggests.

https://github.com/NixOS/nixpkgs/pull/119942
