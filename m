From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Thu, 06 Apr 2023 21:01:21 +0000
Message-ID: <223664.rc1160255766@nixpkgs.nixlore.dev>
In-Reply-To: <223664.rc1160184357@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev> <223664.rc1160184357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#discussion_r1160255766
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/stdenv.nix b/pkgs/development/compilers/cudatoolkit/stdenv.nix
> @@ -0,0 +1,10 @@
> [...]
> +, wrapCCWith
> +, stdenv
> +, compatibleStdenv
> +}:
> +
> +overrideCC stdenv (wrapCCWith rec {
> +  cc = compatibleStdenv.cc.cc;
> +  libcxx = stdenv.cc.cc.lib;

not a blocker for this PR, but would it be possible to include a simple check for gcc11's libstdc++ in `preBuild` or something like that in `backendStdenv`?
