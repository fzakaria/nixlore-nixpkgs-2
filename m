From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 09 Mar 2023 08:20:46 +0000
Message-ID: <209870.rc1130633309@nixpkgs.nixlore.dev>
In-Reply-To: <209870.patch.7553d0fe2980@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.patch.7553d0fe2980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1130633309
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -19,7 +19,7 @@
>  , libcxx ? null
>  , gccForLibs ? if useCcForLibs then cc else null
>  # same as `gccForLibs`, but generalized beyond clang
> -, useCcForLibs ? isClang
> +, useCcForLibs ? isClang || (!(cc.passthru.isFromBootstrapFiles or false) && (with stdenvNoCC; buildPlatform==hostPlatform && hostPlatform==targetPlatform))

Whitespace: `buildPlatform==hostPlatform && hostPlatform==targetPlatform` -> `buildPlatform == hostPlatform && hostPlatform == targetPlatform`
