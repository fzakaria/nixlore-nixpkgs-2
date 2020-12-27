From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mp3gain: Fix vulnerabilities
Date: Sun, 27 Dec 2020 15:47:47 +0000
Message-ID: <100980.rc549128181@nixpkgs.nixlore.dev>
In-Reply-To: <100980.rc545731881@nixpkgs.nixlore.dev>
References: <100980@nixpkgs.nixlore.dev> <100980.rc545731881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100980#discussion_r549128181
X-GitHub-Login: devhell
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

Thank you @doronbehar, I've replaced the copy of the patch from openSuSE with the one from Gentoo because I couldn't find a plain-text version there.

The information on if it will be included upstream is not known to me. Development is very slow on that project.
