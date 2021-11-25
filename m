From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_13.libcxx: fix darwin build
Date: Thu, 25 Nov 2021 17:42:22 +0000
Message-ID: <147289.rc757064169@nixpkgs.nixlore.dev>
In-Reply-To: <147289.rc757051997@nixpkgs.nixlore.dev>
References: <147289@nixpkgs.nixlore.dev> <147289.rc757051997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147289#discussion_r757064169
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/13/libcxx/default.nix b/pkgs/development/compilers/llvm/13/libcxx/default.nix
> @@ -1,15 +1,23 @@
> [...]
>    inherit version;
>  
>    inherit src;
> -  sourceRoot = "source/${pname}";
> +  sourceRoot = "source/libcxx";
>  
> -  outputs = [ "out" "dev" ];
> +  outputs = [ "out" ] ++ lib.optional (!isCxxHeaders) "dev";

I tried, but it failed to evaluate when I did this.

```console
❯ nix-build -A llvmPackages_13.libcxx
these 3 derivations will be built:
  /nix/store/9za4wnq6g4kzls8kda2lma2axhppgis4-cxx-headers-13.0.0.drv
  /nix/store/yhfjvzqrz6d1rs8d7mfifsvm4i6c0rdd-libcxxabi-13.0.0.drv
  /nix/store/2c18dsqr57z2sl6bw0y85ziz44349jn7-libcxx-13.0.0.drv
building '/nix/store/9za4wnq6g4kzls8kda2lma2axhppgis4-cxx-headers-13.0.0.drv'...
Error: _assignFirst found no valid variant!
```
