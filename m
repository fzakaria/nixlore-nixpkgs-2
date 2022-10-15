From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: Create .so link only if enableShared is set to true
Date: Sat, 15 Oct 2022 15:21:06 +0000
Message-ID: <195969.rc996319494@nixpkgs.nixlore.dev>
In-Reply-To: <195969.rc995979391@nixpkgs.nixlore.dev>
References: <195969@nixpkgs.nixlore.dev> <195969.rc995979391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195969#discussion_r996319494
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
> @@ -37,6 +37,7 @@ let
>        then "i386"
>        else null;
>  
> +  enableShared = !(stdenv.hostPlatform.isx86_32 && stdenv.hostPlatform.useLLVM);

I am going to cc @Ericson2314 in here
