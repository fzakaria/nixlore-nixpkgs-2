From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust.lib.envVars: clean up unnecessary variables
Date: Sun, 22 Oct 2023 10:53:07 +0000
Message-ID: <260167.r1691412409@nixpkgs.nixlore.dev>
In-Reply-To: <260167@nixpkgs.nixlore.dev>
References: <260167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260167#pullrequestreview-1691412409
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might be right about the `CC_*` and `CXX_` variables.  But... does it hurt to set them?  Our `setup.sh` (which is basically the C/C++ equivalent of `buildRustPackage`) sets all kinds of `CC_FOR_BUILD` and similar environment variables even when they might not be technically necessary for some specific build.

And after the whole nightmare with `.cargo/config`'s `linker` setting getting clobbered by `RUSTFLAGS`, it feels like it's just safer to set these things in the one place (non-`RUSTFLAGS` environment variables) where we know cargo won't ignore our wishes...

But if you really really want to get rid of the `CC_` and `CXX_` environment variables I won't make a stink about it.

The one `CARGO_TARGET_*_LINKER` environment variable you removed, however, is different.  I know for sure I had a case where that was necessary; I had to fight quite hard to get that to work.  See below.  Please don't remove that variable just yet...  if it really bothers you give me a chance to reconstruct and document the exact case where it's needed.
