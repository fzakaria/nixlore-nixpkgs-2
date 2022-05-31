From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigervnc: add support for darwin
Date: Tue, 31 May 2022 14:58:44 +0000
Message-ID: <173797.rc885748637@nixpkgs.nixlore.dev>
In-Reply-To: <173797.rc878535506@nixpkgs.nixlore.dev>
References: <173797@nixpkgs.nixlore.dev> <173797.rc878535506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173797#discussion_r885748637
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

Noted, that makes sense. Fixed with latest force push. `awk` one-liner removes the inappropriate lines and the `.app` is instead copied to the source folder.
