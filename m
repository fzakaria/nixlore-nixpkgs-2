From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkDerivation, bintools-wrapper: move `defaultHardeningFlags` determination to `bintools-wrapper`
Date: Sun, 22 Oct 2023 10:58:33 +0000
Message-ID: <259070.c1774062164@nixpkgs.nixlore.dev>
In-Reply-To: <259070@nixpkgs.nixlore.dev>
References: <259070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259070#issuecomment-1774062164
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I'm okay with this if there are any (even just one) hardening flags that are passed to the linker rather than the c-compiler. Is there such a flag?
> 

There are three already and likely more to come.

> Why not make it a top-level non-derivation attribute in the packageset like `pkgs.default-gcc-version`? Then it can be overridden with a simple overlay rather than having to build a whole new stdenv.

It doesn't feel like there's a huge amount of prior art for polluting `pkgs` with build-related settings. `default-gcc-version` feels like it's there because it's used in `all-packages.nix` itself.
