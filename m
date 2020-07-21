From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Redox OS as a target
Date: Tue, 21 Jul 2020 07:21:04 +0000
Message-ID: <93568.rc457888505@nixpkgs.nixlore.dev>
In-Reply-To: <93568.patch.60fd049b6552@nixpkgs.nixlore.dev>
References: <93568@nixpkgs.nixlore.dev> <93568.patch.60fd049b6552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93568#discussion_r457888505
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/6/default.nix b/pkgs/development/compilers/gcc/6/default.nix
> @@ -120,6 +120,11 @@ stdenv.mkDerivation ({
>      repo = "gcc-vc4";
>      rev = "e90ff43f9671c760cf0d1dd62f569a0fb9bf8918";
>      sha256 = "0gxf66hwqk26h8f853sybphqa5ca0cva2kmrw5jsiv6139g0qnp8";
> +  } else if stdenv.targetPlatform.isRedox then fetchFromGitHub {
> +    owner = "redox-os";
> +    repo = "gcc";
> +    rev = "f360ac095028d286fc6dde4d02daed48f59813fa";

This `rev` at least isn't the master branch. Where is this coming from? Maybe add a comment.
