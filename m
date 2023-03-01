From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthingtray: 1.3.1 -> 1.3.2
Date: Wed, 01 Mar 2023 16:52:22 +0000
Message-ID: <209062.rc1122047878@nixpkgs.nixlore.dev>
In-Reply-To: <209062.rc1061904309@nixpkgs.nixlore.dev>
References: <209062@nixpkgs.nixlore.dev> <209062.rc1061904309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209062#discussion_r1122047878
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
> @@ -19,30 +19,24 @@
> [...]
> -  patches = [
> -    # Fix Exec= path in runtime-generated
> -    # ~/.config/autostart/syncthingtray.desktop file - this is required because
> -    # we are wrapping the executable. We can't use `substituteAll` because we
> -    # can't use `${placeholder "out"}` because that will produce the $out of
> -    # the patch derivation itself, and not of syncthing's "out" placeholder.
> -    # Hence we use a C definition with NIX_CFLAGS_COMPILE
> -    ./use-nix-path-in-autostart.patch

> Patch gets unreferenced but not remoed from nixpkgs?

Thanks for catching that! Removed it.
