From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvdbackup: fix build with libdvdread >= 6.1.0
Date: Tue, 15 Sep 2020 05:03:22 +0000
Message-ID: <97776.rc488387247@nixpkgs.nixlore.dev>
In-Reply-To: <97776.patch.e8d1a486fb95@nixpkgs.nixlore.dev>
References: <97776@nixpkgs.nixlore.dev> <97776.patch.e8d1a486fb95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97776#discussion_r488387247
X-GitHub-Login: jonringer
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

do you mind adding a comment as to why this is necessary and when it could be removed? (if it's already in master)
