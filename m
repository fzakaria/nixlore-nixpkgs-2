From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arm-trusted-firmware: remove version parameter
Date: Fri, 05 Aug 2022 18:17:02 +0000
Message-ID: <185004.rc939059464@nixpkgs.nixlore.dev>
In-Reply-To: <185004.rc938652286@nixpkgs.nixlore.dev>
References: <185004@nixpkgs.nixlore.dev> <185004.rc938652286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185004#discussion_r939059464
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

> why don't we remove the version input in line 20?

Yeah, I'd like to do that, but it will break any expressions that are using it.  The `buildArmTrustedFirmware` attr in `top-level.nix` is used by device-specific callers outside in packages that are not kept in nixpkgs (stuff in nixos-hardware or similar).

But I can't imagine any situation where somebody is overriding `version` and the expression is doing what they want it to do.  Do you think causing some breakage is okay in that situation?

> thats really ugly.

IMHO there are a lot of ugly things (overriding `postFetch`, the "don't use fetchpatch here" comments, etc) and footguns in nixpkgs' fetchers.  I assume most of this is waiting on `ca-derivations` before making a proper fix.
