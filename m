From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigervnc: add support for darwin
Date: Fri, 20 May 2022 20:52:49 +0000
Message-ID: <173797.rc878538857@nixpkgs.nixlore.dev>
In-Reply-To: <173797.rc878535506@nixpkgs.nixlore.dev>
References: <173797@nixpkgs.nixlore.dev> <173797.rc878535506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173797#discussion_r878538857
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/tigervnc/default.nix b/pkgs/tools/admin/tigervnc/default.nix
> @@ -31,14 +45,16 @@ stdenv.mkDerivation rec {
> [...]
>      fontPath=
>      substituteInPlace vncviewer/vncviewer.cxx \
>         --replace '"/usr/bin/ssh' '"${openssh}/bin/ssh'
>  
>      cp unix/xserver21.1.1.patch unix/xserver211.patch
>      source_top="$(pwd)"
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace release/makemacapp.in --replace 'hdiutil' '/usr/bin/hdiutil'

For darwin, we need the generated .app, which gets built when `make dmg` is run, which itself calls `hdiutil`, which isn't (to my knowledge) available within nix. While elsewhere in the PR I use `undmg` to extract that `.dmg`'s `.app`, I'm not sure how else to build it.

A slightly more intrusive approach would be to actually edit https://github.com/TigerVNC/tigervnc/blob/master/release/makemacapp.in to remove the .dmg generation lines altogether and just copy the `.app` directly, but I assumed that'd be more likely to break on a version bump.
