From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkDerivation, bintools-wrapper: move `defaultHardeningFlags` determination to `bintools-wrapper`
Date: Sun, 22 Oct 2023 07:55:29 +0000
Message-ID: <259070.r1691387739@nixpkgs.nixlore.dev>
In-Reply-To: <259070@nixpkgs.nixlore.dev>
References: <259070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259070#pullrequestreview-1691387739
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While most hardening flags are arguably more of a c-compiler thing, it works better to put them in bintools-wrapper

I'm okay with this if there are any (even just one) hardening flags that are passed to the linker rather than the c-compiler.  Is there such a flag?

If the linker really handles zero hardening flags, and is unlikely to handle any in the future, then I think the bintools-wrapper is a pretty unintuitive place to stash this default.

> because cc-wrapper can easily refer to bintools but not vice-versa.

Why not make it a top-level non-derivation attribute in the packageset like `pkgs.default-gcc-version`?  Then it can be overridden with a simple overlay rather than having to build a whole new stdenv.

See also my comment below; even if we keep the defaultHardeningFlags in the bintools-wrapper we should make sure the defaulting logic happens in Nix rather than bash so you can change the defaults without rebuilding `gcc`.
