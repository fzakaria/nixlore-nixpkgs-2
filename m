From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: add support for loading plugins, revert symbiflow changes
Date: Fri, 15 Jan 2021 16:40:06 +0000
Message-ID: <109461.rc558427071@nixpkgs.nixlore.dev>
In-Reply-To: <109461.patch.51d1125f24af@nixpkgs.nixlore.dev>
References: <109461@nixpkgs.nixlore.dev> <109461.patch.51d1125f24af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109461#discussion_r558427071
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghdl/default.nix b/pkgs/development/compilers/ghdl/default.nix
> @@ -23,7 +25,7 @@ stdenv.mkDerivation rec {
>      sed -i 's/check_version 7.0/check_version 7/g' configure
>    '';
>  
> -  configureFlags = lib.optional (backend == "llvm")
> +  configureFlags = [ "--enable-synth" ] ++ lib.optional (backend == "llvm")
>      "--with-llvm-config=${llvm}/bin/llvm-config";

```suggestion
  configureFlags = [
    "--enable-synth"
  ] ++ lib.optional (backend == "llvm") "--with-llvm-config=${llvm}/bin/llvm-config";
```
