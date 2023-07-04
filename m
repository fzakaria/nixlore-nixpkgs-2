From: "skyfmmf" <skyfmmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stgit: 1.5 -> 2.3.0
Date: Tue, 04 Jul 2023 10:37:50 +0000
Message-ID: <205220.rc1251847964@nixpkgs.nixlore.dev>
In-Reply-To: <205220.rc1084018066@nixpkgs.nixlore.dev>
References: <205220@nixpkgs.nixlore.dev> <205220.rc1084018066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205220#discussion_r1251847964
X-GitHub-Login: skyfmmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/stgit/default.nix b/pkgs/applications/version-management/stgit/default.nix
> @@ -40,24 +45,20 @@ python3Packages.buildPythonApplication rec {
> [...]
> +  buildPhase = [ "make" "all" ] ++ makeFlags;
> 
> -  checkTarget = "test";
> -  checkFlags = [ "PERL_PATH=${perl}/bin/perl" ];
> +  checkPhase = [ "make" "test" ] ++ makeFlags;
> 
> -  installTargets = [ "install" "install-doc" "install-html" ];
> +  installPhase = [ "make" "install" "install-man" "install-html" ] ++ makeFlags;

As this is the recommended way to package Rust programs with custom build processes, I'll stick with installPhase. But I updated it to be a multiline string as you noted.
