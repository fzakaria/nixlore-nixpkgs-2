From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison: M4i -> M5b
Date: Wed, 19 Jul 2023 12:52:15 +0000
Message-ID: <244225.rc1268031223@nixpkgs.nixlore.dev>
In-Reply-To: <244225.rc1267996034@nixpkgs.nixlore.dev>
References: <244225@nixpkgs.nixlore.dev> <244225.rc1267996034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244225#discussion_r1268031223
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/unison/default.nix b/pkgs/development/compilers/unison/default.nix
> @@ -1,23 +1,23 @@
>  { lib, stdenv, fetchurl, autoPatchelfHook
> -, ncurses5, zlib, gmp
> +, ncurses6, zlib, gmp

Are there any recommendations? In this case, if you choose the wrong ncurses, the auto patch elf hook will fail. 

In that case, IMO the visibility of the problem gets lost on the derivation and you’d have to go to all-packages to understand what the issue is.

I am not against changing it, but I just hit this issue bumping unison in this PR, and it was straightforward to identify the issue.
