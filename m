From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc/{11,12}: update buildFlags for `--disable-bootstrap` case
Date: Tue, 28 Feb 2023 21:00:44 +0000
Message-ID: <217995.rc1120762730@nixpkgs.nixlore.dev>
In-Reply-To: <217995.patch.8a05f77b5d4d@nixpkgs.nixlore.dev>
References: <217995@nixpkgs.nixlore.dev> <217995.patch.8a05f77b5d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217995#discussion_r1120762730
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/11/default.nix b/pkgs/development/compilers/gcc/11/default.nix
> @@ -249,9 +249,9 @@ stdenv.mkDerivation ({
>  
>    targetConfig = if targetPlatform != hostPlatform then targetPlatform.config else null;
>  
> -  buildFlags = optional
> -    (targetPlatform == hostPlatform && hostPlatform == buildPlatform)
> -    (if profiledCompiler then "profiledbootstrap" else "bootstrap");
> +  buildFlags =

Should we wrap a `lib.optional` outside? `buildFlags` is documented as a list of strings.
