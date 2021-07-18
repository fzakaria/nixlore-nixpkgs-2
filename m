From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Fix GHC not building with musl
Date: Sun, 18 Jul 2021 23:42:31 +0000
Message-ID: <129289.rc671915710@nixpkgs.nixlore.dev>
In-Reply-To: <129289.rc663967264@nixpkgs.nixlore.dev>
References: <129289@nixpkgs.nixlore.dev> <129289.rc663967264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129289#discussion_r671915710
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.4.nix b/pkgs/development/compilers/ghc/8.10.4.nix
> @@ -38,13 +38,31 @@
> [...]
>      (if useLLVM then "perf-cross" else "perf-cross-ncg")
>  
> +, #  Whether to build sphinx documentation.
> +  enableDocs ? (
> +    # Docs disabled for musl and cross because it's a large task to keep
> +    # all `sphinx` dependencies building in those environments.
> +    # `sphinx` pullls in among others:
> +    # Ruby, Python, Perl, Rust, OpenGL, Xorg, gtk, LLVM.

Sphinx is only used at build time, so all these should be no problem except for annoying bugs where stuff is target sensative.
