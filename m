From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texinfo: 6.8 -> 7.0.2
Date: Sat, 11 Feb 2023 12:35:42 +0000
Message-ID: <215699.rc1103619877@nixpkgs.nixlore.dev>
In-Reply-To: <215699.patch.0e50c09cf4e5@nixpkgs.nixlore.dev>
References: <215699@nixpkgs.nixlore.dev> <215699.patch.0e50c09cf4e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215699#discussion_r1103619877
X-GitHub-Login: ncfavier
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

```suggestion
  checkFlags = lib.optionals (!stdenv.hostPlatform.isMusl && lib.versionOlder version "7") [
```
