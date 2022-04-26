From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv.mkDerivation: be less strict about check execution for cross
Date: Tue, 26 Apr 2022 04:17:11 +0000
Message-ID: <140271.rc858252607@nixpkgs.nixlore.dev>
In-Reply-To: <140271.rc734324183@nixpkgs.nixlore.dev>
References: <140271@nixpkgs.nixlore.dev> <140271.rc734324183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140271#discussion_r858252607
X-GitHub-Login: r-burns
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

Yeah, I think we should just scrap the current isCompatible definition. I don't think nixpkgs has any API guarantee, certainly not for dusty corners of stdenv like this.

The name "canExecute" better describes the directionality of the relationship anyway, i.e. (A can execute B) vs. (B can execute A). Hard to tell which one is executing which when just using "isCompatible"
