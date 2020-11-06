From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldc: 1.20.1 -> 1.24.0
Date: Fri, 06 Nov 2020 15:54:25 +0000
Message-ID: <102964.rc518842138@nixpkgs.nixlore.dev>
In-Reply-To: <102964.rc518835770@nixpkgs.nixlore.dev>
References: <102964@nixpkgs.nixlore.dev> <102964.rc518835770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102964#discussion_r518842138
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ldc/generic.nix b/pkgs/development/compilers/ldc/generic.nix
> @@ -56,16 +56,14 @@ stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs = [
> -    cmake ninja makeWrapper unzip ldcBootstrap lit lit.python
> +    cmake ldcBootstrap lit lit.python llvm_11 makeWrapper ninja unzip
>    ]
>    ++ stdenv.lib.optionals stdenv.hostPlatform.isDarwin [
>      darwin.apple_sdk.frameworks.Foundation
>      # https://github.com/NixOS/nixpkgs/issues/57120
>      # https://github.com/NixOS/nixpkgs/pull/59197#issuecomment-481972515

Don't think so, those are build dependencies and I didn't saw dependency changes on the release notes of LDC.
