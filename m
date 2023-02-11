From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texinfo: 6.8 -> 7.0.2
Date: Sat, 11 Feb 2023 12:39:10 +0000
Message-ID: <215699.rc1103620201@nixpkgs.nixlore.dev>
In-Reply-To: <215699.rc1103619877@nixpkgs.nixlore.dev>
References: <215699@nixpkgs.nixlore.dev> <215699.rc1103619877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215699#discussion_r1103620201
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
> @@ -58,7 +62,7 @@ stdenv.mkDerivation {
>      && !stdenv.isDarwin
>      && !stdenv.isSunOS; # flaky
>  
> -  checkFlags = lib.optionals (!stdenv.hostPlatform.isMusl) [
> +  checkFlags = lib.optionals (!stdenv.hostPlatform.isMusl && lib.versionOlder version "7.0")) [

Thanks for the suggestion, I saw the faulty duplicate parenthesis and addressed this already. Will remove the `.0` from the version as you suggested and rebase and force push.
