From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arm-trusted-firmware: remove version parameter
Date: Sat, 06 Aug 2022 20:39:06 +0000
Message-ID: <185004.rc939573316@nixpkgs.nixlore.dev>
In-Reply-To: <185004.rc938652286@nixpkgs.nixlore.dev>
References: <185004@nixpkgs.nixlore.dev> <185004.rc938652286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185004#discussion_r939573316
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
> @@ -33,7 +33,7 @@ let
>        owner = "ARM-software";
>        repo = "arm-trusted-firmware";
>        rev = "v${version}";
> -      sha256 = "sha256-WDJMMIWZHNqxxAKeHiZDxtPjfsfQAWsbYv+0o0PiJQs=";
> +      sha256 = assert version=="2.7"; "sha256-WDJMMIWZHNqxxAKeHiZDxtPjfsfQAWsbYv+0o0PiJQs=";

> > Do you think causing some breakage is okay in that situation?
> 
> Yes

Done: 72679fb5efb77a236aada53ed54493a42d2fb42d

> > don't use fetchpatch here

> Those are required because we need to bootstrap fetchpatch somehow

Maybe this isn't the place to discuss it, but the easy fix is to simply have the `stdenv` bootstrapper's `stageFun` do the same thing for `fetchpatch` that it already does for `fetchurl`:

```
        fetchpatchBoot = import ../../build-support/fetchpatch/boot.nix {
          inherit system;
          perl = bootstrapTools;
        };

```

Then all those comments and the footgun both go away.

Is there some obvious reason why this wouldn't work?  If not I can write a PR.

My other gripe is that the `hash` passed to `fetchpatch` should be the hash of the patch *before* it is modified, but that's a longer discussion.
