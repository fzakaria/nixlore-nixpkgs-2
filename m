From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: separateDebugInfo = true
Date: Sat, 04 Mar 2023 19:08:53 +0000
Message-ID: <216864.rc1125516171@nixpkgs.nixlore.dev>
In-Reply-To: <216864.rc1125447132@nixpkgs.nixlore.dev>
References: <216864@nixpkgs.nixlore.dev> <216864.rc1125447132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216864#discussion_r1125516171
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -261,6 +261,14 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  # To use the debug information on the fly (without installation)
> +  # add the outPath of root.debug into NIX_DEBUG_INFO_DIRS (in PATH-like format)
> +  # and make sure that gdb from Nixpkgs can be found in PATH.
> +  #
> +  # Building with debug info and separating them is not supported on all systems
> +  # e.g. Darwin fails to support it (#203380)
> +  separateDebugInfo = stdenv.hostPlatform.isLinux;

well if we start doing that everywhere in nixpkgs the day separateDebugInfo starts being available for darwin (which does not seem unlikely, thanks to this thread I discovered https://github.com/NixOS/nixpkgs/pull/188347 ) we will have to modify a lot of packages to benefit from it.
