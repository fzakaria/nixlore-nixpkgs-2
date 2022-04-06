From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] tree-wide: fix unused installCheckPhase's (or be explicit about disabling them)
Date: Wed, 06 Apr 2022 19:16:53 +0000
Message-ID: <166730.rc844307955@nixpkgs.nixlore.dev>
In-Reply-To: <166730.rc840901749@nixpkgs.nixlore.dev>
References: <166730@nixpkgs.nixlore.dev> <166730.rc840901749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166730#discussion_r844307955
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/14/lldb/default.nix b/pkgs/development/compilers/llvm/14/lldb/default.nix
> @@ -141,5 +144,6 @@ stdenv.mkDerivation (rec {
>  
>    meta = llvm_meta // {
>      description = "man pages for LLDB ${version}";
> +    broken = true; # TODO: sort out python installation

Okay let's work on how to resolve that separately.

For now keep the installCheckPhase's in our broken LLDB's as-is, will sort how we want to address this (collapse the outputs, patch the build system, mark broken, ...) in a dedicated PR.  Thanks!
