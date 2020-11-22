From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: fix darwin -> linux cross compilation
Date: Sun, 22 Nov 2020 09:20:41 +0000
Message-ID: <103517.rc528306890@nixpkgs.nixlore.dev>
In-Reply-To: <103517.patch.8f9ac602bc47@nixpkgs.nixlore.dev>
References: <103517@nixpkgs.nixlore.dev> <103517.patch.8f9ac602bc47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103517#discussion_r528306890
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

This is going to cause problems in multiple places, we should not set this at all if the target platform is linux. This might also be wrong for darwin->darwin cross.
