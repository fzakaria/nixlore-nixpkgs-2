From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.xcode: add automated download helper
Date: Fri, 28 Jul 2023 04:19:56 +0000
Message-ID: <245826.c1654976543@nixpkgs.nixlore.dev>
In-Reply-To: <245826@nixpkgs.nixlore.dev>
References: <245826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245826#issuecomment-1654976543
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script here seems fine but I don't think I feel good about trying to use Xcode blobs as a build tool within Nix(pkgs). It'll never work with cross builds and it goes against the current migration to using as pure an LLVM toolchain as possible. Ideally we will have fewer binary blobs and bitrotting Apple OSS dumps in the future and move closer to the kinds of Clang toolchains used by Firefox and Chrome to make their macOS builds. The deprecation of [xcbuild](https://github.com/facebookarchive/xcbuild) is admittedly a spanner in the works of this though.

Can you explain the advantages you think using Xcode as a build environment would have over the way the Darwin toolchain has been evolving lately?
