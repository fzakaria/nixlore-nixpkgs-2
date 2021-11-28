From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: fix cross compilation
Date: Sun, 28 Nov 2021 14:41:45 +0000
Message-ID: <147692.rc757906633@nixpkgs.nixlore.dev>
In-Reply-To: <147692.rc757904164@nixpkgs.nixlore.dev>
References: <147692@nixpkgs.nixlore.dev> <147692.rc757904164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147692#discussion_r757906633
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -51,7 +51,8 @@ stdenv.mkDerivation rec {
>      sha256 = "15iw7982g6vc4jy1l9kk1z9sl5bm1bdbwr74y7nvwjs1nffhig7f";
>    };
>  
> -  nativeBuildInputs = [ makeWrapper python python.pkgs.sphinx python.pkgs.sphinx_rtd_theme pkg-config flex bison meson ninja ]
> +  nativeBuildInputs = with buildPackages.buildPackages; [ perl python3 python3.pkgs.sphinx python3.pkgs.sphinx_rtd_theme binutils ]

We do not need crossing binutils here, as only `strings` is used in the build, thus `buildPackages.buildPackages` is a viable choice, same for python and perl.
