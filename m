From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Julia build system
Date: Sat, 31 Dec 2022 00:16:19 +0000
Message-ID: <208379.rc1059553768@nixpkgs.nixlore.dev>
In-Reply-To: <208379.patch.8918dcc7e90e@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev> <208379.patch.8918dcc7e90e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379#discussion_r1059553768
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/build-julia-package.nix b/pkgs/development/compilers/julia/build-julia-package.nix
> @@ -0,0 +1,158 @@
> [...]
> +          ${if stdenv.system == "i686-linux" then ''
> +            patchelf --set-interpreter ${stdenv.cc.libc}/lib/ld-linux.so.2 $fn;
> +          ''
> +          else if stdenv.system == "x86_64-linux" then ''
> +            echo $fn
> +            patchelf --set-interpreter ${stdenv.cc.libc}/lib/ld-linux-x86-64.so.2 $fn;
> +          ''
> +          else ""}

Using `stdenv.cc.bintools.dynamicLinker` is more portable than these if else.
