From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: fix cross compilation
Date: Mon, 29 Nov 2021 23:23:18 +0000
Message-ID: <147692.rc758812085@nixpkgs.nixlore.dev>
In-Reply-To: <147692.rc757926354@nixpkgs.nixlore.dev>
References: <147692@nixpkgs.nixlore.dev> <147692.rc757926354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147692#discussion_r758812085
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -51,7 +51,9 @@ stdenv.mkDerivation rec {
>      sha256 = "15iw7982g6vc4jy1l9kk1z9sl5bm1bdbwr74y7nvwjs1nffhig7f";
>    };
>  
> -  nativeBuildInputs = [ makeWrapper python python.pkgs.sphinx python.pkgs.sphinx_rtd_theme pkg-config flex bison meson ninja ]
> +  depsBuildBuild = [ buildPackages.stdenv.cc binutils perl python3 python3Packages.sphinx python3Packages.sphinx_rtd_theme ];

I don't think the Python stuff should be moved here — it works fine for me in `nativeBuildInputs`, and there shouldn't be anything different about `depsBuildBuild` for Python stuff since it doesn't have a target platform.  Similarly, `perl` should be a native build input.
