From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] libGL: use headers from glvnd
Date: Mon, 05 Apr 2021 18:22:55 +0000
Message-ID: <118479.rc607247722@nixpkgs.nixlore.dev>
In-Reply-To: <118479.rc607101498@nixpkgs.nixlore.dev>
References: <118479@nixpkgs.nixlore.dev> <118479.rc607101498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118479#discussion_r607247722
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -210,6 +211,15 @@ stdenv.mkDerivation {
> [...]
> +
> +    tests.devDoesNotDependOnLLVM = stdenv.mkDerivation {
> +      name = "mesa-dev-does-not-depend-on-llvm";
> +      buildCommand = ''
> +        mkdir $out
> +        echo ${self.dev} >>$out/derivations
> +      '';
> +      disallowedRequisites = [ llvmPackages.llvm self.drivers ];

In that case I think you need to be more careful with overriding, passing the overridden version in.
