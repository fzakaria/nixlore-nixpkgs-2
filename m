From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: Create .so link only if enableShared is set to true
Date: Fri, 14 Oct 2022 17:25:28 +0000
Message-ID: <195969.rc995979391@nixpkgs.nixlore.dev>
In-Reply-To: <195969.patch.3014ff342486@nixpkgs.nixlore.dev>
References: <195969@nixpkgs.nixlore.dev> <195969.patch.3014ff342486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195969#discussion_r995979391
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
> @@ -37,6 +37,7 @@ let
>        then "i386"
>        else null;
>  
> +  enableShared = !(stdenv.hostPlatform.isx86_32 && stdenv.hostPlatform.useLLVM);

Please justify this, why would i686 + LLVM need to disable shared libs?
