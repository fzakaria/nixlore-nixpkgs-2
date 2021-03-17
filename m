From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Wed, 17 Mar 2021 17:30:22 +0000
Message-ID: <105026.c801271356@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-801271356
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have a clue what I have done, but this seems to fix the build: [Kloenk@d14cd7b](https://github.com/Kloenk/nixpkgs/commit/d14cd7b237fc878f9fab44506291b26e11b1765e)

The `sdk` package is meant to be private and not referred to outside of the Darwin package set. In general nixpkgs doesn’t use a sysroot, and in this case it should be sufficient to drop the flag entirely.

> Do I understand I't correctly, that `pkgs.darwin.apple_sdk.sdk` was renamed to `pkgs.darwin.apple_sdk.MacOSX-SDK`?

Practically yes, but it should be implementation detail. If a package is failing because of this rename it should probably be fixed in the package. I know of one occurrence in qtwebengine, which I hope to remove in #116528.

> Somehow the rebase also changed rust back to llvmPackages_5, which does not build compiler-rt on my m1 darwin. Will try tomorrow to build rustc with llvmPackages_11

I replaced the old patch with the new patch, but I should have composed them. My mistake.
