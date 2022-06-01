From: "polynomialspace" <polynomialspace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: broken = stdenv.isDarwin -> stdenv.isDarwin && stdenv.isx86_64
Date: Wed, 01 Jun 2022 16:25:55 +0000
Message-ID: <175653.rc887004927@nixpkgs.nixlore.dev>
In-Reply-To: <175653.rc886309729@nixpkgs.nixlore.dev>
References: <175653@nixpkgs.nixlore.dev> <175653.rc886309729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175653#discussion_r887004927
X-GitHub-Login: polynomialspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hugo/default.nix b/pkgs/applications/misc/hugo/default.nix
> @@ -33,7 +33,7 @@ buildGoModule rec {
>    '';
>  
>    meta = with lib; {
> -    broken = stdenv.isDarwin;
> +    broken = stdenv.isDarwin && stdenv.isx86_64;

@bobby285271 I mean, for a "proper" fix, can we test the SDK since that seems to be what's specifically the issue?
something like
```
builtins.compareVersions darwin.apple_sdk.MacOSX-SDK.version "10.13" < 0
```
