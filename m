From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.26.10 -> 6.28.06
Date: Fri, 11 Aug 2023 15:48:03 +0000
Message-ID: <215187.rc1291527097@nixpkgs.nixlore.dev>
In-Reply-To: <215187.rc1290963693@nixpkgs.nixlore.dev>
References: <215187@nixpkgs.nixlore.dev> <215187.rc1290963693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215187#discussion_r1291527097
X-GitHub-Login: veprbl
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

Thanks for the tip. Fixed.
