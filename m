From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv.mkDerivation: be less strict about check execution for cross
Date: Mon, 25 Apr 2022 19:45:53 +0000
Message-ID: <140271.rc857970956@nixpkgs.nixlore.dev>
In-Reply-To: <140271.rc734324183@nixpkgs.nixlore.dev>
References: <140271@nixpkgs.nixlore.dev> <140271.rc734324183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140271#discussion_r857970956
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -100,8 +100,8 @@ in
>  let
>    # TODO(@oxij, @Ericson2314): This is here to keep the old semantics, remove when
>    # no package has `doCheck = true`.
> -  doCheck' = doCheck && stdenv.hostPlatform == stdenv.buildPlatform;
> -  doInstallCheck' = doInstallCheck && stdenv.hostPlatform == stdenv.buildPlatform;
> +  doCheck' = doCheck && stdenv.hostPlatform.isCompatible stdenv.buildPlatform;
> +  doInstallCheck' = doInstallCheck && stdenv.hostPlatform.isCompatible stdenv.buildPlatform;

Indeed, `isCompatible` is used in two places:

* `capnproto`
* linux `stdenv`

and both seem to check for executability, so maybe we should just scrap that entirely?
