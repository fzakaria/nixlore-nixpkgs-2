From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mp3gain: Fix vulnerabilities
Date: Fri, 18 Dec 2020 10:11:16 +0000
Message-ID: <100980.rc545731881@nixpkgs.nixlore.dev>
In-Reply-To: <100980.patch.487fb291d9d0@nixpkgs.nixlore.dev>
References: <100980@nixpkgs.nixlore.dev> <100980.patch.487fb291d9d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100980#discussion_r545731881
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mp3gain/default.nix b/pkgs/applications/audio/mp3gain/default.nix
> @@ -11,6 +11,12 @@ stdenv.mkDerivation {
>  
>    sourceRoot = ".";
>  
> +  patchFlags = "-p2";
> +
> +  patches = [
> +    ./patches/0001-fix-security-bugs.patch

1. There aren't any other patches there right? No need to put it in a directory if there's only 1 patch, IMO.
2. Please add a comment saying where the patch came from, or ideally fetch it with `fetchpatch`. Also, is it pending for inclusion upstream? Will it be included in the next release - answers to these should be in a comment.
