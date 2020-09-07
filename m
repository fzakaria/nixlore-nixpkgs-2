From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/adapters.nix: add isStatic when static stdenv adapter is used
Date: Mon, 07 Sep 2020 11:54:44 +0000
Message-ID: <97047.c688276678@nixpkgs.nixlore.dev>
In-Reply-To: <97047@nixpkgs.nixlore.dev>
References: <97047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97047#issuecomment-688276678
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally the meaning of `isStatic` seems to have some unclear edge cases.  If everything is static or everything is dynamic, it's clear, but for example, using this adapter on per-package basis may give unexpected problems &ndash; though perhaps we don't really care for such edge cases (yet)?

I converted some `isMusl` cases to `isStatic`, and even in that small sample I think there were multiple cases: some because the package itself was producing static libs, some because of a dependency being (only) a static lib.
