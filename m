From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: fix darwin -> linux cross compilation
Date: Thu, 26 Nov 2020 19:42:31 +0000
Message-ID: <103517.rc531203418@nixpkgs.nixlore.dev>
In-Reply-To: <103517.rc528306890@nixpkgs.nixlore.dev>
References: <103517@nixpkgs.nixlore.dev> <103517.rc528306890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103517#discussion_r531203418
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -206,6 +206,8 @@ stdenv.mkDerivation ({
>  
>  
>    '' + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
> +    unset NIX_COREFOUNDATION_RPATH

The way that's currently added isn't great and was also done before most of the cross work. Most things, including the counterpart that overrides this when [frameworks](https://github.com/NixOS/nixpkgs/blob/bb7b1b59c860a23010473b0408f56c91f7d0c810/pkgs/os-specific/darwin/apple-sdk/framework-setup-hook.sh#L38-L42) are included, use `addEnvHooks` which I think would improve the situation.

Ideally this would also just be another setup-hook, just for the pure CF. The reason I added it here was to ensure that the hooks from frameworks run last. There's probably a better way to do that.

For testing it might be possible to use an `if (stdenv.hostPlatform != stdenv.buildPlatform) then addEnvHook else export` in the preHook but that might be too late. Either way the proper thing should probably go to staging.
