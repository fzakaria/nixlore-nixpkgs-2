From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mathcomp-analysis: etc
Date: Tue, 20 Jun 2023 10:23:20 +0000
Message-ID: <237928.rc1235059932@nixpkgs.nixlore.dev>
In-Reply-To: <237928.rc1235036557@nixpkgs.nixlore.dev>
References: <237928@nixpkgs.nixlore.dev> <237928.rc1235036557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237928#discussion_r1235059932
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/mathcomp-analysis/default.nix b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
> @@ -39,7 +38,7 @@ let
>    packages = [ "classical" "analysis" ];
>  
>    mathcomp_ = package: let
> -      classical-deps = [ mathcomp.algebra mathcomp-finmap hierarchy-builder ];
> +      classical-deps = [ mathcomp.algebra mathcomp-finmap ];

The dependency is already [added below](https://github.com/NixOS/nixpkgs/pull/237928/files#diff-0bdd8a94e555cca69d7d4900f59a73697c7b083d531c33e865feefe3a5605b13R84) with a condition on the version number. Adding it unconditionally breaks mathcomp < 0.3.4
