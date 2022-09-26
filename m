From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libelf: fix android cross-compile
Date: Mon, 26 Sep 2022 16:28:20 +0000
Message-ID: <192629.rc980266625@nixpkgs.nixlore.dev>
In-Reply-To: <192629.patch.792988c35e66@nixpkgs.nixlore.dev>
References: <192629@nixpkgs.nixlore.dev> <192629.patch.792988c35e66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192629#discussion_r980266625
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libelf/default.nix b/pkgs/development/libraries/libelf/default.nix
> @@ -27,6 +27,11 @@ stdenv.mkDerivation rec {
>  
>    doCheck = true;
>  
> +  preConfigure = lib.optionalString (stdenv.hostPlatform.useAndroidPrebuilt) ''

Can just do
```suggestion
  preConfigure = if !stdenv.hostPlatform.useAndroidPrebuilt then null else ''
```
and mass rebuild separately.
