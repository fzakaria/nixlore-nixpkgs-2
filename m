From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling aarch64-multiplatform elm package returns Error "attribute 'runtimeShell' missing"
Date: Thu, 08 Sep 2022 12:06:52 +0000
Message-ID: <188296.c1240627641@nixpkgs.nixlore.dev>
In-Reply-To: <188296@nixpkgs.nixlore.dev>
References: <188296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188296#issuecomment-1240627641
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The correct fix is to replace `pkgs.makeWrapper` with `pkgs.buildPackages.makeWrapper`, leaving everything as is. The magic splicing of `nativeBuildInputs` works also for `buildTools`, but both can only do this if the package is received as a direct `callPackage` argument and not taken from `pkgs` manually.

Edit: This was done in c6568adb00.
