From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-wide: add git revisions to alpine git urls
Date: Sat, 11 Mar 2023 20:34:09 +0000
Message-ID: <220653.rc1133144523@nixpkgs.nixlore.dev>
In-Reply-To: <220653.patch.7097fbe6a6c2@nixpkgs.nixlore.dev>
References: <220653@nixpkgs.nixlore.dev> <220653.patch.7097fbe6a6c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220653#discussion_r1133144523
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/presage/default.nix b/pkgs/development/libraries/presage/default.nix
> @@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      (fetchpatch {
> -      url = "https://git.alpinelinux.org/aports/plain/community/presage/gcc6.patch";
> +      url = "https://git.alpinelinux.org/aports/plain/community/presage/gcc6.patch?id=40e2044c9ecb36eacb3a1fd043f09548d210dc01";

To make it zero rebuilds:
```suggestion
      name = "gcc6.patch";
      url = "https://git.alpinelinux.org/aports/plain/community/presage/gcc6.patch?id=40e2044c9ecb36eacb3a1fd043f09548d210dc01";
```
