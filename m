From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvdbackup: fix build with libdvdread >= 6.1.0
Date: Mon, 14 Sep 2020 18:42:08 +0000
Message-ID: <97776.rc488144568@nixpkgs.nixlore.dev>
In-Reply-To: <97776.patch.e8d1a486fb95@nixpkgs.nixlore.dev>
References: <97776@nixpkgs.nixlore.dev> <97776.patch.e8d1a486fb95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97776#discussion_r488144568
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/dvdbackup/default.nix b/pkgs/applications/video/dvdbackup/default.nix
> @@ -11,6 +11,12 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ libdvdread libdvdcss dvdauthor ];
>  
> +  patchFlags = [ "-p0" ];

`fetchpatch` itself can actually do the equivalent of this with its `stripLen` parameter, and the result allows you to use different values for different patches. It's not important, just letting you know.
