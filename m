From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: broken = stdenv.isDarwin -> stdenv.isDarwin && stdenv.isx86_64
Date: Wed, 01 Jun 2022 04:33:27 +0000
Message-ID: <175653.rc886309729@nixpkgs.nixlore.dev>
In-Reply-To: <175653.patch.ab67a02a10df@nixpkgs.nixlore.dev>
References: <175653@nixpkgs.nixlore.dev> <175653.patch.ab67a02a10df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175653#discussion_r886309729
X-GitHub-Login: bobby285271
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

It will still be nice to document why this is broken :smile_cat: 

```suggestion
    # TODO: Remove once nixpkgs uses macOS SDK 10.14+ for x86_64-darwin
    # Undefined symbols for architecture x86_64: "_SecTrustEvaluateWithError"
    # https://github.com/NixOS/nixpkgs/issues/101229
    broken = stdenv.isDarwin && stdenv.isx86_64;
```
