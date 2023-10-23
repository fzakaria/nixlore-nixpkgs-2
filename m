From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkDerivation, bintools-wrapper: move `defaultHardeningFlags` determination to `bintools-wrapper`
Date: Mon, 23 Oct 2023 09:00:21 +0000
Message-ID: <259070.rc1368345448@nixpkgs.nixlore.dev>
In-Reply-To: <259070.patch.1a5bd697adec@nixpkgs.nixlore.dev>
References: <259070@nixpkgs.nixlore.dev> <259070.patch.1a5bd697adec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259070#discussion_r1368345448
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -33,6 +33,26 @@
>  , useMacosReexportHack ? false
>  , wrapGas ? false
>  
> +, defaultHardeningFlags ? with stdenvNoCC; [

```suggestion
# Note: the hardening flags are part of the bintools-wrapper, rather than
# the cc-wrapper, because a few of them are handled by the linker.
, defaultHardeningFlags ? with stdenvNoCC; [
```
