From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: separateDebugInfo = true
Date: Mon, 27 Feb 2023 19:40:34 +0000
Message-ID: <216864.rc1119226786@nixpkgs.nixlore.dev>
In-Reply-To: <216864.patch.b96226578e84@nixpkgs.nixlore.dev>
References: <216864@nixpkgs.nixlore.dev> <216864.patch.b96226578e84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216864#discussion_r1119226786
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -53,6 +53,13 @@
> [...]
>  , noSplash ? false
> +  # To use the debug information on the fly (without installation)
> +  # add the outPath of root.debug into NIX_DEBUG_INFO_DIRS (in PATH-like format)
> +  # and make sure that gdb from Nixpkgs can be found in PATH.
> +  #
> +  # Building with debug info and separating them is not supported on all systems
> +  # e.g. Darwin fails to support it (#203380)
> +, withDebugInfo ? stdenv.hostPlatform.isLinux

you don't need to make it optional because of darwin, setting separatedebuginfo to true is ignored on darwin
