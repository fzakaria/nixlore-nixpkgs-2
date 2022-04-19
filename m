From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix python3Packages.jaxlibWithCuda
Date: Tue, 19 Apr 2022 07:55:02 +0000
Message-ID: <169279.rc852710991@nixpkgs.nixlore.dev>
In-Reply-To: <169279.rc852635452@nixpkgs.nixlore.dev>
References: <169279@nixpkgs.nixlore.dev> <169279.rc852635452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169279#discussion_r852710991
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4243,20 +4243,23 @@ in {
>  
>    jaxlib-bin = callPackage ../development/python-modules/jaxlib/bin.nix {
>      cudaSupport = pkgs.config.cudaSupport or false;
> -    inherit (self.tensorflow) cudaPackages;

This was actually at my request way back when @ndl first introduced the jaxlib source build. The original thinking being that people may be using JAX and TF together in which case it would be inefficient to have two different CUDA versions lying around. As time has gone on, it's turned out to be more of a burden on JAX than a benefit IMHO. TF just has some weird and outdated CUDA version constraints that are a PITA to work with (currently stuck on <=11.2).

Upgrading the CUDA version was essential to fix the build in this case since we needed to use a CUDA version with support for gcc11.
