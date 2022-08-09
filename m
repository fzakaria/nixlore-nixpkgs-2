From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid hardcoding toolchains in build tools / compilers
Date: Tue, 09 Aug 2022 23:14:18 +0000
Message-ID: <185742.c1209983052@nixpkgs.nixlore.dev>
In-Reply-To: <185742@nixpkgs.nixlore.dev>
References: <185742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185742#issuecomment-1209983052
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah, sorry I'm not familiar with cmake, but yes, in some cases you'd need upstream support, for example in bazel upstream hardcodes paths to the default macOS toolchain so I sent a patch to look for it in `PATH` instead: https://github.com/bazelbuild/bazel/pull/16010, if upstream supports the common `CC`, `LD` etc environment variables then making it not specific to Nix might be looking for `NIX_CC` but then falling back to `CC` for example.
