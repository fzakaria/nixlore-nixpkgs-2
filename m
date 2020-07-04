From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.zconfig: fix build
Date: Sat, 04 Jul 2020 15:22:53 +0000
Message-ID: <92164.rc449781590@nixpkgs.nixlore.dev>
In-Reply-To: <92164.patch.74367cf2f12e@nixpkgs.nixlore.dev>
References: <92164@nixpkgs.nixlore.dev> <92164.patch.74367cf2f12e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92164#discussion_r449781590
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zconfig/default.nix b/pkgs/development/python-modules/zconfig/default.nix
> @@ -16,13 +17,16 @@ buildPythonPackage rec {
>      sha256 = "0s7aycxna07a04b4rswbkj4y5qh3gxy2mcsqb9dmy0iimj9f9550";
>    };
>  
> -  patches = stdenv.lib.optional stdenv.hostPlatform.isMusl ./remove-setlocale-test.patch;
> +  patches = [
> +    (fetchpatch {

generally I like to state why the patch is being included, and when it can be removed
```suggestion
    # fixes 3.8+ logger validation issues, has been merged into master, remove next bump
    (fetchpatch {
```
