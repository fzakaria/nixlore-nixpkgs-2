From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: fix cross compilation
Date: Tue, 03 May 2022 08:07:31 +0000
Message-ID: <147986.rc863554851@nixpkgs.nixlore.dev>
In-Reply-To: <147986.rc863552985@nixpkgs.nixlore.dev>
References: <147986@nixpkgs.nixlore.dev> <147986.rc863552985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147986#discussion_r863554851
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12690,7 +12690,7 @@ with pkgs;
>    gcc_latest = gcc11;
>  
>    # Use the same GCC version as the one from stdenv by default
> -  gfortran = wrapCC (gccStdenv.cc.cc.override {
> +  gfortran = wrapCC (gcc11.cc.override {

Instead of hardcoding `gcc11`, can we use `gcc` here? My intention was to make the unversioned gfortran attr resolve to the same version as the unversioned gcc attr.
