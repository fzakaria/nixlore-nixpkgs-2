From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: fix cross compilation
Date: Tue, 03 May 2022 08:04:28 +0000
Message-ID: <147986.rc863552985@nixpkgs.nixlore.dev>
In-Reply-To: <147986.patch.f6c57619358d@nixpkgs.nixlore.dev>
References: <147986@nixpkgs.nixlore.dev> <147986.patch.f6c57619358d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147986#discussion_r863552985
X-GitHub-Login: NickCao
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

Some context in https://github.com/NixOS/nixpkgs/pull/148539, need to find a much more proper fix.
