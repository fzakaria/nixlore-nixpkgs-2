From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fossil: fix cross
Date: Sat, 21 Jan 2023 14:20:19 +0000
Message-ID: <211283.rc1083295103@nixpkgs.nixlore.dev>
In-Reply-To: <211283.rc1081415498@nixpkgs.nixlore.dev>
References: <211283@nixpkgs.nixlore.dev> <211283.rc1081415498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211283#discussion_r1083295103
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

no, this adds a `cc`/`gcc` command and so it would silently break cross-compilation due to possibly having wrong arch binaries in outputs if a package's build system was not made properly
