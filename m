From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dose3: init 6.1
Date: Thu, 24 Jun 2021 20:19:46 +0000
Message-ID: <126721.rc658254938@nixpkgs.nixlore.dev>
In-Reply-To: <126721.rc658251014@nixpkgs.nixlore.dev>
References: <126721@nixpkgs.nixlore.dev> <126721.rc658251014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126721#discussion_r658254938
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/stdlib-shims/default.nix b/pkgs/development/ocaml-modules/stdlib-shims/default.nix
> @@ -10,6 +10,9 @@ buildDunePackage rec {
>    useDune2 = lib.versionAtLeast ocaml.version "4.08";
>    minimumOCamlVersion = "4.02";
>    doCheck = true;
> +
> +  passthru.tests = { inherit dose3; };

This is used by CI to test changes. When `stdlib-shims` package is changed/upgraded, CI will also test building `dose3` package. It's useful for providing feedback on the existence of broken downstream packages.
