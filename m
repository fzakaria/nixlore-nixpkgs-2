From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: fix paths for native compilation
Date: Fri, 25 Sep 2020 04:56:41 +0000
Message-ID: <98673.rc494747119@nixpkgs.nixlore.dev>
In-Reply-To: <98673.rc494744940@nixpkgs.nixlore.dev>
References: <98673@nixpkgs.nixlore.dev> <98673.rc494744940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98673#discussion_r494747119
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -75,9 +75,9 @@ in stdenv.mkDerivation {
> [...]
>  
>            # Executable paths necessary for compilation (ld, as):
> -          "${lib.getBin stdenv.cc.cc}"
> -          "${lib.getBin stdenv.cc.bintools}"
> -          "${lib.getBin stdenv.cc.bintools.bintools}"
> +          "${lib.getBin stdenv.cc.cc}/bin"
> +          "${lib.getBin stdenv.cc.bintools}/bin"
> +          "${lib.getBin stdenv.cc.bintools.bintools}/bin"

Hm... I read those docs differently than you, but I can certainly see the confusion. Give the `/bin` version a shot to see if it works for you, too. In the overlay issue I linked, you can see that another user was pulling `as` in via another mechanism, and it's not hard to imagine some `as` getting onto `$PATH` through various out-of-band mechanisms.
