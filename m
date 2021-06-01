From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.junit: init 2.0.2
Date: Tue, 01 Jun 2021 14:17:24 +0000
Message-ID: <125218.rc643146004@nixpkgs.nixlore.dev>
In-Reply-To: <125218.r673131009@nixpkgs.nixlore.dev>
References: <125218@nixpkgs.nixlore.dev> <125218.r673131009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125218#discussion_r643146004
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/junit/junit_alcotest.nix b/pkgs/development/ocaml-modules/junit/junit_alcotest.nix
> @@ -0,0 +1,22 @@
> [...]
> +  shared = (import ./shared.nix) { inherit lib fetchFromGitHub; };
> +in
> +  buildDunePackage rec {
> +    pname = "junit_alcotest";
> +    inherit (shared) src version meta;
> +    useDune2 = true;
> +
> +    buildInputs = [

Only one of either `propagatedBuildInputs` or `buildInputs` is required.
