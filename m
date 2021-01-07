From: "ElXreno" <ElXreno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccacheStdenv: prefer default extraConfig from ccacheWrapper
Date: Thu, 07 Jan 2021 09:58:49 +0000
Message-ID: <108594.rc553225550@nixpkgs.nixlore.dev>
In-Reply-To: <108594@nixpkgs.nixlore.dev>
References: <108594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108594#discussion_r553225550
X-GitHub-Login: ElXreno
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

In my opinion, `null' is not equivalent to an empty string. I think there may be some problems here.
How about comparing it to an empty string? Or is this not required and everything will work?
