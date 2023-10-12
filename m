From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311: fix cross to/from musl
Date: Thu, 12 Oct 2023 10:43:20 +0000
Message-ID: <260641.rc1356632831@nixpkgs.nixlore.dev>
In-Reply-To: <260641.rc1356623632@nixpkgs.nixlore.dev>
References: <260641@nixpkgs.nixlore.dev> <260641.rc1356623632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260641#discussion_r1356632831
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -302,9 +302,12 @@ in with passthru; stdenv.mkDerivation {
> [...]
>      ./3.7/fix-finding-headers-when-cross-compiling.patch
> -  ] ++ optionals stdenv.hostPlatform.isLoongArch64 [
> +  ] ++ optionals ((stdenv.hostPlatform.isLoongArch64 || stdenv.buildPlatform != stdenv.hostPlatform) && pythonOlder "3.12") [
>      # https://github.com/python/cpython/issues/90656
>      ./loongarch-support.patch
> +  ] ++ optionals (stdenv.buildPlatform != stdenv.hostPlatform && pythonAtLeast "3.11" && pythonOlder "3.13") [
> +    # backport https://github.com/python/cpython/issues/95855
> +    ./platform-triplet-detection.patch

Yes, _however_ that is a mass rebuild, which I guess we would want to avoid even on staging-next at this stage
