From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: drop submodules in favor of Nixpkgs
Date: Sun, 13 Aug 2023 20:23:19 +0000
Message-ID: <239291.rc1292850914@nixpkgs.nixlore.dev>
In-Reply-To: <239291.rc1260362927@nixpkgs.nixlore.dev>
References: <239291@nixpkgs.nixlore.dev> <239291.rc1260362927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239291#discussion_r1292850914
X-GitHub-Login: ConnorBaker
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

Good catch! Resolved in latest.
