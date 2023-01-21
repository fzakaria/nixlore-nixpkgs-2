From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fossil: fix cross
Date: Sat, 21 Jan 2023 15:35:23 +0000
Message-ID: <211283.rc1083302410@nixpkgs.nixlore.dev>
In-Reply-To: <211283.rc1081415498@nixpkgs.nixlore.dev>
References: <211283@nixpkgs.nixlore.dev> <211283.rc1081415498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211283#discussion_r1083302410
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/fossil/default.nix b/pkgs/applications/version-management/fossil/default.nix
> @@ -23,6 +24,8 @@ stdenv.mkDerivation rec {
>      sha256 = "1knff50rr8f39myxj50fprb9ya87cslmwz7zzfya56l33r7i7jh3";
>    };
>  
> +  depsBuildBuild = [ buildPackages.stdenv.cc ];

Ah, I see. Yeah, some build system would suck enough to fall into this.

Perhaps a simple toggle like `buildsInternalTools = true;` could be added to avoid having to depend on `buildPackages` in every derivation where this is the case.
