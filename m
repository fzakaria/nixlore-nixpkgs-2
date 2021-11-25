From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_13.libcxx: fix darwin build
Date: Thu, 25 Nov 2021 17:15:14 +0000
Message-ID: <147289.rc757051997@nixpkgs.nixlore.dev>
In-Reply-To: <147289.patch.7994b1dfc0a5@nixpkgs.nixlore.dev>
References: <147289@nixpkgs.nixlore.dev> <147289.patch.7994b1dfc0a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147289#discussion_r757051997
X-GitHub-Login: toonn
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

Wouldn't it be simpler if dev would be the single output when only building the headers?
