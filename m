From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] modules-closure.sh: rewrite to use modinfo + small rust program
Date: Mon, 25 Jan 2021 23:09:25 +0000
Message-ID: <109094.c767171567@nixpkgs.nixlore.dev>
In-Reply-To: <109094@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094#issuecomment-767171567
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The use right here is probably fine, it's strictly a "native build input" use case, so no cross-compilation will be required for this feature.

(The following does not really apply for this instance... But this is causing a precedent, so I will say it.)

With that said, adding Rust dependencies to the basic build environment without `nix-build -A pkgsCross.aarch64-multiplatform.tests.writers.bin.rust` building successfully is, in my opinion, a bad idea.

Adding Rust dependencies *as things are currently* would be a regression against cross-compiling NixOS, which @flokli had recently managed to manage without external workarounds for a few generations. (Before a regression in an upstream dep caused new breakage.)
