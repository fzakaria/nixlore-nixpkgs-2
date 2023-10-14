From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkDerivation, bintools-wrapper: move `defaultHardeningFlags` determination to `bintools-wrapper`
Date: Sat, 14 Oct 2023 23:51:45 +0000
Message-ID: <259070.rc1359683540@nixpkgs.nixlore.dev>
In-Reply-To: <259070.rc1359643615@nixpkgs.nixlore.dev>
References: <259070@nixpkgs.nixlore.dev> <259070.rc1359643615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259070#discussion_r1359683540
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -33,6 +33,26 @@
>  , useMacosReexportHack ? false
>  , wrapGas ? false
>  
> +, defaultHardeningFlags ? with stdenvNoCC; [

Arguably because it's exposed as a passthru you can always do e.g. `prev.override { defaultHardeningFlags = prev.defaultHardeningFlags ++ ["foo"]; }`
