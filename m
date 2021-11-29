From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Stdenv overhaul `broken` flag
Date: Mon, 29 Nov 2021 19:43:37 +0000
Message-ID: <140325.c981957417@nixpkgs.nixlore.dev>
In-Reply-To: <140325@nixpkgs.nixlore.dev>
References: <140325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140325#issuecomment-981957417
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there's three main distinct ways in which a package can be non-functioning:
- Evaluation: An evaluation error caused from Nix, e.g. a missing attribute or a `throw`
- Buildtime: An error caused when the derivation is built, e.g. an unsupported Python interpreter version or a missing dependency
- Runtime: An error caused when the built derivation is used at runtime, e.g. it crashes with a segfault

The use case for `broken`, `badPlatforms` and co. is that they _elevate_ an error from buildtime/runtime to evaluation time, so that we don't waste resources like build farm or people hours.

Considering this, I propose this:
- Evaluation: For actual evaluation errors (not elevated buildtime/runtime errors), we don't need anything special. These happen wherever they happen in the code
- Buildtime: Have a new generic attribute like `meta.knownBuildErrors` which is for manually elevating buildtime errors to evaluation errors. E.g. specifying
  ```nix
  mkDerivation {
    # ...
    meta.knownBuildErrors.pythonVersion =
      "Package ${pname} doesn't support Python interpreter version ${python.version}";
  }
  ```
  indicates that while you can theoretically evaluate the package, by default it won't let because it throws the `knownBuildErrors` (or rather, it only throws these errors when you access the `.drvPath`/`.outPath`).
- Runtime: Similarly, we can have a generic attribute `meta.knownRuntimeErrors` which is for manually elevating runtime errors to evaluation errors. E.g. specifying
  ```nix
  mkDerivation {
    # ...
    meta.knownRuntimeErrors.segfault =
      "This package is known to segfault when started for unknown reason";
  }
  ```
  indicates that while you can theoretically evaluate and build the package, by default it won't let you because it throws the `knownRuntimeErrors`.

Doing it this way then makes it very clear which attribute should be used for what: Build errors can be put in `knownBuildErrors` and runtime errors can be put in `knownRuntimeErrors`.

Notably I'm also suggesting for these to be an attribute set, where the key should be used to indicate the type of error (and ideally we'd have a registry of error type keys). Doing it like this makes it very flexible for the future:
- Some people may want to ignore one type of error, e.g. `pythonVersion`
- Errors can be merged together (e.g. for wrapped builders)
- Wrappers builders could also disable one type of error if they believe they can fix it
