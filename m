From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stgit: 1.5 -> 2.3.0
Date: Mon, 23 Jan 2023 12:50:52 +0000
Message-ID: <205220.rc1084018066@nixpkgs.nixlore.dev>
In-Reply-To: <205220.patch.b5324488242b@nixpkgs.nixlore.dev>
References: <205220@nixpkgs.nixlore.dev> <205220.patch.b5324488242b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205220#discussion_r1084018066
X-GitHub-Login: SuperSandro2000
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

This should be kept installTargets. installPhase and checkPhase are multiline strings, not lists.
