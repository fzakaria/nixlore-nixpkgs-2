From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccacheStdenv: prefer default extraConfig from ccacheWrapper
Date: Thu, 07 Jan 2021 14:05:43 +0000
Message-ID: <108594.rc553347134@nixpkgs.nixlore.dev>
In-Reply-To: <108594.rc553225550@nixpkgs.nixlore.dev>
References: <108594@nixpkgs.nixlore.dev> <108594.rc553225550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108594#discussion_r553347134
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11364,10 +11364,11 @@ in
>  
>    ccacheStdenv = lowPrio (makeOverridable ({ extraConfig, stdenv }:
>      overrideCC stdenv (buildPackages.ccacheWrapper.override {
> -      inherit extraConfig;
>        inherit (stdenv) cc;
> +    } // lib.optionalAttrs (extraConfig != null) {

I changed the default value of `extraConfig` for `ccacheStdenv` from an empty string to null to use as a marker to indicate that the field hasn't been overwritten, so there shouldn't be any problem with this check.

Although, this means that if `extraConfig` is explicitly overridden with null, the default `extraConfig` will still be used from `ccacheWrapper` which may be confusing. I will try to make this work without a null marker.
