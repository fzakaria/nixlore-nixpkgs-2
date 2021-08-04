From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qtkeychain: 0.9.1 -> 0.12.0
Date: Wed, 04 Aug 2021 14:50:56 +0000
Message-ID: <132457.rc682691543@nixpkgs.nixlore.dev>
In-Reply-To: <132457.patch.e6a3b8597ac9@nixpkgs.nixlore.dev>
References: <132457@nixpkgs.nixlore.dev> <132457.patch.e6a3b8597ac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132457#discussion_r682691543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtkeychain/default.nix b/pkgs/development/libraries/qtkeychain/default.nix
> @@ -30,7 +27,7 @@ stdenv.mkDerivation rec {
>    ;
>  
>    buildInputs = lib.optionals (!stdenv.isDarwin) [ libsecret ]
> -    ++ (if withQt5 then [ qtbase qttools ] else [ qt4 ])
> +    ++ [ qtbase qttools ]
>      ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [

```suggestion
    ++ lib.optionals stdenv.isDarwin [
```
