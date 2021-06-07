From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] terra: Update, CUDA support, and LLVM split-outputs fix
Date: Mon, 07 Jun 2021 22:43:08 +0000
Message-ID: <125896.rc646988468@nixpkgs.nixlore.dev>
In-Reply-To: <125896.rc646985505@nixpkgs.nixlore.dev>
References: <125896@nixpkgs.nixlore.dev> <125896.rc646985505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125896#discussion_r646988468
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/terra/default.nix b/pkgs/development/compilers/terra/default.nix
> @@ -1,68 +1,87 @@
> [...]
> -    EOF
> +    substituteInPlace src/CMakeLists.txt \
> +      --subst-var INCLUDE_PATH
> +  '';
> 
> +  preConfigure = ''
>      mkdir -p build
>      cp ${luajitSrc} build/${luajitArchive}

`fetchFromGitHub` outputs a directory tree and `cmake/Modules/GetLuaJIT.cmake` expects a tarball. I found easier to pack the source than remove the tarball references from the cmake module; it's cleaner too, this way we don't need to patch `cmake/Modules/GetLuaJIT.cmake`.
