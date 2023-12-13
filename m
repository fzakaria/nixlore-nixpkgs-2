From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Allow the linker to be chosen independently
Date: Wed, 13 Dec 2023 20:23:17 +0000
Message-ID: <122778.rc1425847491@nixpkgs.nixlore.dev>
In-Reply-To: <122778.rc1114577086@nixpkgs.nixlore.dev>
References: <122778@nixpkgs.nixlore.dev> <122778.rc1114577086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122778#discussion_r1425847491
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -48,7 +48,22 @@ in
>        lib.mapNullable (rs: rs ++ [ bintools ]) (stdenv.allowedRequisites or null);
>    };
>  
> -  stdenvNoLibs = mkStdenvNoLibs stdenv;
> +  stdenvNoLibs =
> +    if stdenv.hostPlatform != stdenv.buildPlatform && (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isDarwin.useLLVM or false)

https://github.com/NixOS/nixpkgs/pull/274047
