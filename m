From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bioperl: init at 1.7.8
Date: Tue, 09 Aug 2022 09:21:28 +0000
Message-ID: <185691.rc941107339@nixpkgs.nixlore.dev>
In-Reply-To: <185691.rc940923107@nixpkgs.nixlore.dev>
References: <185691@nixpkgs.nixlore.dev> <185691.rc940923107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185691#discussion_r941107339
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -1521,6 +1521,27 @@ let
>      };
>    };
>  
> +  BioPerl = buildPerlPackage {

The package does not have a Build.PL so `buildPerlModule `cannot be used. But `ModuleBuild` is still needed as a dependency, otherwise it will not compile.
