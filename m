From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl: run tests in passthru
Date: Wed, 29 Jun 2022 21:35:39 +0000
Message-ID: <178869.rc910432507@nixpkgs.nixlore.dev>
In-Reply-To: <178869.rc909317347@nixpkgs.nixlore.dev>
References: <178869@nixpkgs.nixlore.dev> <178869.rc909317347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178869#discussion_r910432507
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -177,16 +182,23 @@ stdenv.mkDerivation rec {
> [...]
>      inherit opensslSupport openssl;
>      tests = {
> -      inherit curlpp coeurl;
> -      haskell-curl = haskellPackages.curl;
> -      ocaml-curly = ocamlPackages.curly;
> -      php-curl = phpExtensions.curl;
> -      pycurl = python3.pkgs.pycurl;
> +      withCheck = finalAttrs.finalPackage.overrideAttrs (_: { doCheck = true; });

yeah release.nix is kind of a mess (or maybe I'm unfamiliar) and it strips all packages down using `hydraJobs`. It's supposed to help that evaluator release memory.
If you add the passthru tests as "normal" packages somewhere in `pkgs`, you won't have to deal with the release.nix code as much.

Maybe do something like this in `pkgs/test/default.nix`?

```nix

corePackageTests = recurseIntoAttrs {
  curl = recurseIntoAttrs pkgs.curl.tests;
};

```

That should give you `pkgs.tests.corePackageTests`, which you can use in the release files.
