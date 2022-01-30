From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `yaml-to-dhall` is not included in `dhall-json`
Date: Sun, 30 Jan 2022 03:49:43 +0000
Message-ID: <157325.c1025062057@nixpkgs.nixlore.dev>
In-Reply-To: <157325@nixpkgs.nixlore.dev>
References: <157325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157325#issuecomment-1025062057
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Short answer

The `yaml-to-dhall` executable is now provided by a separate `dhall-yaml` package.

# Long answer

You can find some explanation of this here: https://github.com/dhall-lang/dhall-haskell/tree/master/dhall-yaml#introduction

… but I'll also expand upon that in more detail.

The organization behind the two packages is an artifact of the Haskell ecosystem's YAML support.  There are two Haskell packages that support YAML:

* The `yaml` package is a wrapper around the C `libyaml` library with a BSD 3-clause license
* The `HsYAML` package is a more recent pure Haskell implementation of YAML support, but with a GPLv3 license

Originally, all of the tools (`dhall-to-{json,yaml}` and `{yaml,json}-to-dhall`) were provided by the `dhall-json` package back when there was only the `yaml` package.  The main reason for bundling both JSON and YAML tools within the same package is because Haskell's `aeson` package (which provided JSON support) and Haskell's `yaml` package (which provided YAML support) shared the same underlying representation, so when we implemented JSON support we got YAML support essentially for free.

However, there were a few downsides of using the `yaml` package:

* It depended on a C library

  … so it was incompatible with non-native backends such as GHCJS

* It reused the `Value` type from the `aeson` package

  In some ways this was a feature (again, JSON support meant YAML support for free), but in other ways this was a downside, because the `Value` type from the `aeson` package does not correctly model some YAML features

So we decided to split out a separate `dhall-yaml` package which would depend on the newer `HsYAML` package, that way the `dhall-json` package could keep its BSD 3-clause license.

However, the next question was how to avoid name conflicts between the `dhall-to-yaml` and `yaml-to-dhall` executables provided by the `dhall-json` and `dhall-yaml` packages.

For `dhall-to-yaml`, we decided to name the one from the `dhall-yaml` package `dhall-to-yaml-ng` to avoid the conflict

For `yaml-to-dhall`, we decided to move it entirely from the `dhall-json` package to the `dhall-yaml` package because correctly handling YAML eventually required some functionality that was only available from the `HsYAML` package.

There was a related discussion about that which you can find here:

https://github.com/dhall-lang/dhall-haskell/issues/1435
