From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvdbackup: fix build with libdvdread >= 6.1.0
Date: Tue, 15 Sep 2020 06:12:28 +0000
Message-ID: <97776.rc488410088@nixpkgs.nixlore.dev>
In-Reply-To: <97776.rc488387247@nixpkgs.nixlore.dev>
References: <97776@nixpkgs.nixlore.dev> <97776.rc488387247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97776#discussion_r488410088
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/dvdbackup/default.nix b/pkgs/applications/video/dvdbackup/default.nix
> @@ -11,6 +11,12 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ libdvdread libdvdcss dvdauthor ];
>  
> +  patchFlags = [ "-p0" ];
> +  patches = [ (fetchpatch {

Added a reference to the related upstream bug report where the patch seems to be originated.
