From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: drop submodules in favor of Nixpkgs
Date: Tue, 11 Jul 2023 22:55:38 +0000
Message-ID: <239291.rc1260362927@nixpkgs.nixlore.dev>
In-Reply-To: <239291.patch.0e4dd6f8ddb7@nixpkgs.nixlore.dev>
References: <239291@nixpkgs.nixlore.dev> <239291.patch.0e4dd6f8ddb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239291#discussion_r1260362927
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/google-benchmark/default.nix b/pkgs/development/libraries/google-benchmark/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  setBuildSharedLibrary = bool:
> +    if bool
> +    then "shared"
> +    else "static";
> +in
> +  stdenv.mkDerivation (finalAttrs: {
> +    strictDeps = true;
> +    pname = "benchmark";

There's already a Google benchmark package in Nixpkgs, under the name `gbenchmark`. Can you merge your extra options into the existing one?

This all sounds like it'll be really useful if it can be made to work btw!
