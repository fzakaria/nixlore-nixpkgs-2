From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Thu, 06 Apr 2023 21:25:37 +0000
Message-ID: <223664.rc1160271235@nixpkgs.nixlore.dev>
In-Reply-To: <223664.rc1160184357@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev> <223664.rc1160184357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#discussion_r1160271235
X-GitHub-Login: SomeoneSerge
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

There's a number arguments that `pkgs/build-support/cc-wrapper/default.nix` accepts. I would guess that both extraBuildCommands and `{extra,native}{Tools,Packages}` must allow setting up with a bit of bash hackery. I have not yet explored them
