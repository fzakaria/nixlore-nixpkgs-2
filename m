From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fossil: fix cross
Date: Thu, 19 Jan 2023 15:15:04 +0000
Message-ID: <211283.rc1081415498@nixpkgs.nixlore.dev>
In-Reply-To: <211283.patch.1456df9742b1@nixpkgs.nixlore.dev>
References: <211283@nixpkgs.nixlore.dev> <211283.patch.1456df9742b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211283#discussion_r1081415498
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

```suggestion
  # required for build time tool `./tools/translate.c`
  depsBuildBuild = [ buildPackages.stdenv.cc ];
```
