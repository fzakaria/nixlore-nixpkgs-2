From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: separateDebugInfo = true
Date: Sat, 04 Mar 2023 18:35:21 +0000
Message-ID: <216864.rc1125512657@nixpkgs.nixlore.dev>
In-Reply-To: <216864.rc1125447132@nixpkgs.nixlore.dev>
References: <216864@nixpkgs.nixlore.dev> <216864.rc1125447132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216864#discussion_r1125512657
X-GitHub-Login: ShamrockLee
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

It could hint users whether the `.debug` output is available or not.

It's quite surprising to see evaluation error about the missing `.debug` output when `.separateDebugInfo` is true.

Besides, separateDebugInfo should trigger the debug build, which changes the building process. (The corresponding logic to have CMake build with "RelWithDebInfo" when `seprateDebugInfo` is true and `cmakeBuildType` not set is not yet implemented. Once it does, ROOT will build extra stuff in response to the CMake flag.)
