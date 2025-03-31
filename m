From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: `overridePythonAttrs` should support `final: prev:` style overrides
Date: Mon, 31 Mar 2025 17:21:24 +0000
Message-ID: <258246.c2766887588@nixpkgs.nixlore.dev>
In-Reply-To: <258246@nixpkgs.nixlore.dev>
References: <258246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258246#issuecomment-2766887588
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following PR enable `buildPythonPackage` to take fixed-point arguments (`finalAttrs: { }`).

- #271387

The the main challenge is its accepting `stdenv` as an argument. The fixed-point argument is supposed to be fixed by `sdenv.mkDerivation`, and we cannot properly extract the argument before knowing which `stdenv` to use.

A solution is to specify custom `stdenv` by overriding `buildPythonPackage` itself, i.e., `buildPythonPackage.override { stdenv = ...; } (finalAttrs: { })`.

- #366593
- #271762

To implement the compatibility layer that redirect existing `stdenv` argument to `<function>.override`, and to avoid complicating the already-hacky `overridePythonAttrs`, we must not let `overridePythonAttrs` accept `finalAttrs`.
