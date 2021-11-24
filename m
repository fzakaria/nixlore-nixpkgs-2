From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tensorflow: 2.4.2 -> 2.7.0
Date: Wed, 24 Nov 2021 21:02:28 +0000
Message-ID: <147081.rc756418593@nixpkgs.nixlore.dev>
In-Reply-To: <147081.patch.148be0ecca65@nixpkgs.nixlore.dev>
References: <147081@nixpkgs.nixlore.dev> <147081.patch.148be0ecca65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147081#discussion_r756418593
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -102,30 +102,92 @@ let
>        wrapt
>    ]);
>  
> -  bazel-build = buildBazelPackage {
> +  rules_cc_patched = stdenv.mkDerivation {

Given all the patches are darwin-specific, I'd have `darwin` somewhere in the name, e.g. `rules_cc_darwin` or smth? (same for `llvm-raw_patched` below)
