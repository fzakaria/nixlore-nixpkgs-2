From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/python: add pytestCheckHook section
Date: Mon, 17 Aug 2020 20:10:32 +0000
Message-ID: <95700.rc471748198@nixpkgs.nixlore.dev>
In-Reply-To: <95700.patch.233dc9c7d189@nixpkgs.nixlore.dev>
References: <95700@nixpkgs.nixlore.dev> <95700.patch.233dc9c7d189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95700#discussion_r471748198
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -538,6 +538,95 @@ buildPythonPackage rec {
> [...]
> +*NOTE:* The `checkPhase` for python maps to the `installCheckPhase` on a
> +normal derivation. This is due to many python packages not behaving well
> +to the pre-installed version of the package. Version info, and natively
> +compiled extensions generally only exist in the install directory, and
> +thus can cause issues when a test suite asserts on that behavior.
> +
> +*NOTE:* Tests should only be disabled if they don't agree with nix,
> +failing tests can still be a good indication that the package is not

```suggestion
*NOTE:* Tests should only be disabled if they don't agree with nix
(e.g. outside dependencies, requiring network access, or flaky tests,
though in those cases as many tests as possible should still be used),
failing tests can still be a good indication that the package is not
```
