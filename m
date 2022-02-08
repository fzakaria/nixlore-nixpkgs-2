From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: terraform: override* attributes do not work on result of terraform.withPlugins
Date: Tue, 08 Feb 2022 14:46:15 +0000
Message-ID: <158620.c1032688617@nixpkgs.nixlore.dev>
In-Reply-To: <158620@nixpkgs.nixlore.dev>
References: <158620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158620#issuecomment-1032688617
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, here's what's going on:

The only attribute that could possibly be passed all the way through is `passthru`, since the `overrideAttrs` that a user sees is _not_ actually the overrideAttrs of the wrapper (which is its own call to `stdenv.mkDerivation`), but that of a call to the function that eventually (conditionally) generates the wrapper.

This wrapper specifies `inherit passthru;`, however the inherited set is not actually from the Terraform derivation either - it is a special override set specified somewhere in this function which only contains the `override*` functions and some other helpers.

In order to pass through _all_ override values, there are two options:

1. The `overrideAttrs` of the stdenv.mkDerivation should not be modified at all - let users modify the wrapper if there is a wrapper.
2. Pass through `passthru` explicitly as `passthru = terraform.passthru // passthru;`. This is the least invasive change and "fixes" this for `passthru` at least, which is good enough for my usecase.
