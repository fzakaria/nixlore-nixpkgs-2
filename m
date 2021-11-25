From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tensorflow: 2.4.2 -> 2.7.0
Date: Thu, 25 Nov 2021 11:52:51 +0000
Message-ID: <147081.rc756823118@nixpkgs.nixlore.dev>
In-Reply-To: <147081.patch.148be0ecca65@nixpkgs.nixlore.dev>
References: <147081@nixpkgs.nixlore.dev> <147081.patch.148be0ecca65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147081#discussion_r756823118
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -102,30 +102,92 @@ let
> [...]
>  
> -  bazel-build = buildBazelPackage {
> +  rules_cc_darwin_patched = stdenv.mkDerivation {
> +    name = "rules_cc-${pname}-${version}";
> +
> +    src = _bazel-build.deps;
> +
> +    prePatch = "pushd rules_cc";

Maybe sourceRoot ist the better option here.
