From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling Nix to aarch64-darwin fails with infinite recursion
Date: Mon, 14 Jun 2021 15:32:28 +0000
Message-ID: <126829.c860780580@nixpkgs.nixlore.dev>
In-Reply-To: <126829@nixpkgs.nixlore.dev>
References: <126829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126829#issuecomment-860780580
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current theory as to why this happens is the following (read `with pkgsCross.aarch64-darwin`):

* `buildPackages.python` gets `openssl` via `callPackage`, so all our splicing stuff happens
* Splicing involves getting a list of all outputs for multiple `pkgsFooBar` sets including `pkgsTargetTarget` <https://github.com/NixOS/nixpkgs/blob/b55bc1679852cbe2b27e7dcd24b5f8e3873e2dda/pkgs/top-level/splice.nix#L63-L68>
* Evaluating the output lists requires knowing the output list for any given derivation for all the package sets this aspects whenever we evaluate this
* `openssl` has an output list whose length depends on `stdenv.cc.isGNU`
* `stdenv.cc` depends on `buildPackages.openssl` due to `Libsystem` / `MacOSX-SDK`'s `nativeBuildInputs` (`pbzx`-> `xar` -> `openssl` / `libxml2` -> `python` -> `openssl`)
* When receiving `openssl` via `callPackage`, the splicing logic happens
* All mentioned uses of `openssl` need a python which is equivalent to `buildPackages.openssl`; however due to splicing also the output list of (roughly) `buildPackages.targetPackages.openssl` needs to be evaluated
* This output list however depends on `buildPackages.targetPackages.stdenv.cc` which completes the circle and causes the infinite recursion

If you set `separateDebugInfo = false` statically in `openssl`, the issue described here does not happen. This supports my hypothesis, so I'm fairly sure about this, but I'd love for someone more knowledgeable about splicing to comment on this — ccing @Ericson2314.

Note that if this is indeed how this happens, we have to rethink stuff like dynamically deciding `separateDebugInfo` in general because it is just asking for bootstrapping eval issues to happen unless these packages are unlikely to ever be used in relation to *anything* in `buildPackages`.
