From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fossil: fix cross
Date: Sat, 21 Jan 2023 15:53:08 +0000
Message-ID: <211283.rc1083304257@nixpkgs.nixlore.dev>
In-Reply-To: <211283.rc1081415498@nixpkgs.nixlore.dev>
References: <211283@nixpkgs.nixlore.dev> <211283.rc1081415498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211283#discussion_r1083304257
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

i think its better to keep it like it currently is as we already have it documented https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/cross-compilation.chapter.md#what-if-my-packages-build-system-needs-to-build-a-c-program-to-be-run-under-the-build-environment-cross-qa-build-c-program-in-build-environment
