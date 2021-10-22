From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv.mkDerivation: be less strict about check execution for cross
Date: Fri, 22 Oct 2021 09:40:19 +0000
Message-ID: <140271.rc734390717@nixpkgs.nixlore.dev>
In-Reply-To: <140271.rc734324183@nixpkgs.nixlore.dev>
References: <140271@nixpkgs.nixlore.dev> <140271.rc734324183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140271#discussion_r734390717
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

Ah, interesting. I suppose we could also introduce a `canExecute` predicate without changing the semantics of `isCompatible`, however I'm not sure what introspecting mode switching could be useful for in nixpkgs?!
