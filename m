From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird: 78.13.0 -> 91.0 and use firefox expression
Date: Thu, 15 Jul 2021 22:01:28 +0000
Message-ID: <130116.rc670833694@nixpkgs.nixlore.dev>
In-Reply-To: <130116.patch.fb9860709c25@nixpkgs.nixlore.dev>
References: <130116@nixpkgs.nixlore.dev> <130116.patch.fb9860709c25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130116#discussion_r670833694
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27290,17 +27290,23 @@ in
> [...]
>    thonny = callPackage ../applications/editors/thonny { };
>  
> -  thunderbird = thunderbird-78;
> +  thunderbirdPackages = recurseIntoAttrs (callPackage ../applications/networking/mailreaders/thunderbird/packages.nix {
> +    callPackage = pkgs.newScope {
> +      inherit (rustPackages) cargo rustc;
> +      libpng = libpng_apng;
> +      gnused = gnused_422;

Is this still needed?
