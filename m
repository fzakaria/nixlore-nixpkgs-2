From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmopolitan: init at 0.3
Date: Thu, 04 Mar 2021 14:36:51 +0000
Message-ID: <114628.rc587521660@nixpkgs.nixlore.dev>
In-Reply-To: <114628.patch.5203f119314b@nixpkgs.nixlore.dev>
References: <114628@nixpkgs.nixlore.dev> <114628.patch.5203f119314b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114628#discussion_r587521660
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cosmopolitan/default.nix b/pkgs/development/libraries/cosmopolitan/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  '';
> +
> +  dontConfigure = true;
> +  dontFixup = true;
> +  enableParallelBuilding = true;
> +
> +  preBuild = ''
> +    makeFlagsArray=(SHELL=/bin/sh AS=${gcc9Stdenv.cc.targetPrefix}as CC=${gcc9Stdenv.cc.targetPrefix}gcc GCC=${gcc9Stdenv.cc.targetPrefix}gcc CXX=${gcc9Stdenv.cc.targetPrefix}g++ LD=${gcc9Stdenv.cc.targetPrefix}ld OBJCOPY=${gcc9Stdenv.cc.targetPrefix}objcopy "MKDIR=mkdir -p")

```suggestion
    makeFlagsArray=(
      SHELL=/bin/sh
      AS=${gcc9Stdenv.cc.targetPrefix}as
      CC=${gcc9Stdenv.cc.targetPrefix}gcc
      GCC=${gcc9Stdenv.cc.targetPrefix}gcc
      CXX=${gcc9Stdenv.cc.targetPrefix}g++
      LD=${gcc9Stdenv.cc.targetPrefix}ld
      OBJCOPY=${gcc9Stdenv.cc.targetPrefix}objcopy
      MKDIR="mkdir -p"
    );
```
