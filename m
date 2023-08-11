From: "hahnjo" <hahnjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.26.10 -> 6.28.06
Date: Fri, 11 Aug 2023 06:58:26 +0000
Message-ID: <215187.rc1290963693@nixpkgs.nixlore.dev>
In-Reply-To: <215187.patch.e29af7a0f99c@nixpkgs.nixlore.dev>
References: <215187@nixpkgs.nixlore.dev> <215187.patch.e29af7a0f99c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215187#discussion_r1290963693
X-GitHub-Login: hahnjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -57,36 +60,37 @@
> [...]
> -        hash = "sha256-LH2RipJICEDWOr7JzX5s0QiUhEwXNMFEJihYKy9qWpo=";
> -      })
> -    ];
> +  clang_patched = llvmPackages_13.clang.cc.overrideAttrs (prev: {
> +    version = "ROOT-patches-13";
> +    sourceRoot = null;
> +    src = fetchgit {
> +      url = "http://root.cern/git/clang.git";

This repository will not be maintained going forward. We have since switched to a fork of the LLVM monorepo, but it there is no tagged version in there that corresponds to 6.28/04 (this will change for future releases). For the time being, I think it would be better to continue using `builtin_clang`.
