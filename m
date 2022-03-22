From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey: use the same LLVM as rustc
Date: Tue, 22 Mar 2022 18:56:06 +0000
Message-ID: <165307.rc832522749@nixpkgs.nixlore.dev>
In-Reply-To: <165307.patch.bd2d128fdc21@nixpkgs.nixlore.dev>
References: <165307@nixpkgs.nixlore.dev> <165307.patch.bd2d128fdc21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165307#discussion_r832522749
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/78.nix b/pkgs/development/interpreters/spidermonkey/78.nix
> @@ -52,7 +51,7 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [
>      autoconf213
>      cargo
> -    llvmPackages_12.llvm # for llvm-objdump
> +    rustc.llvm # for llvm-objdump

I believe this is built for the host system rather than the build system, so this might cause problems when cross-compiling. See: https://github.com/NixOS/nixpkgs/blob/6b5006b249f007141692a3f294b01b13414c7516/pkgs/development/compilers/rust/1_58.nix#L33-L36 (`llvmShared == rustc.llvm`, `llvmPackagesForBuild == rustc.llvmPackages`)
