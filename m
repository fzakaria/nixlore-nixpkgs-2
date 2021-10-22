From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv.mkDerivation: be less strict about check execution for cross
Date: Fri, 22 Oct 2021 09:55:42 +0000
Message-ID: <140271.rc734401659@nixpkgs.nixlore.dev>
In-Reply-To: <140271.rc734324183@nixpkgs.nixlore.dev>
References: <140271@nixpkgs.nixlore.dev> <140271.rc734324183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140271#discussion_r734401659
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

Hmm, what's more, isCompatible seems to only care about CPU, so you have to check the kernel as well to see if you can execute:

https://github.com/NixOS/nixpkgs/blob/6f0b0bb7028cf612298673bf6b5d453bcc7af965/lib/systems/default.nix#L160-L162

(again, incorrect because of mode switching)

So yeah, a canExecute predicate sounds much more correct, and would actually supplant all current usage of this goofy isCompatible predicate.
