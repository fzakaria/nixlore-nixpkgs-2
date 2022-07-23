From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.network_cmds: fix build on aarch64-darwin
Date: Sat, 23 Jul 2022 19:17:46 +0000
Message-ID: <179971.rc928156180@nixpkgs.nixlore.dev>
In-Reply-To: <179971.patch.20447fd0dc49@nixpkgs.nixlore.dev>
References: <179971@nixpkgs.nixlore.dev> <179971.patch.20447fd0dc49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179971#discussion_r928156180
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/network_cmds/default.nix b/pkgs/os-specific/darwin/apple-source-releases/network_cmds/default.nix
> @@ -1,11 +1,14 @@
> [...]
> 
>  appleDerivation {
>    nativeBuildInputs = [ xcbuildHook ];
>    buildInputs = [ libressl_3_4 xnu Librpcsvc libpcap developer_cmds ];
> 
> -  NIX_CFLAGS_COMPILE = " -I./unbound -I${xnu}/Library/Frameworks/System.framework/Headers/";
> +  # Work around error from <stdio.h> on aarch64-darwin:
> +  #     error: 'TARGET_OS_IPHONE' is not defined, evaluates to 0 [-Werror,-Wundef-prefix=TARGET_OS_]

Werror should be dropped instead.
