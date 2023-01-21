From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fossil: fix cross
Date: Sat, 21 Jan 2023 15:42:18 +0000
Message-ID: <211283.rc1083303300@nixpkgs.nixlore.dev>
In-Reply-To: <211283.rc1081415498@nixpkgs.nixlore.dev>
References: <211283@nixpkgs.nixlore.dev> <211283.rc1081415498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211283#discussion_r1083303300
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/fossil/default.nix b/pkgs/applications/version-management/fossil/default.nix
> @@ -23,6 +24,8 @@ stdenv.mkDerivation rec {
>      sha256 = "1knff50rr8f39myxj50fprb9ya87cslmwz7zzfya56l33r7i7jh3";
>    };
>  
> +  depsBuildBuild = [ buildPackages.stdenv.cc ];

mkDerivation can't depend on pkgs and even if it could i wouldn't agree


if stdenv.cc was spliced then we wouldn't have to depend on buildPackages explicitly and depsBuildBuild would automatically pick the correct drv
(currently no `pkgsCross.aarch64-multiplatform.__splicedPackages.stdenv.cc.__spliced` )

semi-related issue https://github.com/NixOS/nixpkgs/issues/211340
