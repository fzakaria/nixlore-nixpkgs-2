From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_stdenv.mkDerivation:_Support_argument_being_a_f?= =?utf-8?q?ixed-point_function_(self:_{_=E2=80=A6_})_instead_of_rec_{_?= =?utf-8?q?=E2=80=A6_}?=
Date: Wed, 29 Jul 2020 22:37:12 +0000
Message-ID: <94198.c665966054@nixpkgs.nixlore.dev>
In-Reply-To: <94198@nixpkgs.nixlore.dev>
References: <94198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94198#issuecomment-665966054
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My biggest question here is whether this impacts performance. For existing code, this effectively changes `mkDerivation` to go from `mkDerivation attrs` to `mkDerivation (lib.fix (_: attrs))` plus a call to `lib.isFunction` (I'm ignoring `overrideAttrs` since that's rarely used within nixpkgs itself). I'm hoping there's no measurable difference with this change, but I'm also not sure how to reasonably measure this.

If there is a measurable performance difference, the definition of `mkDerivation` can be split in two based on the result of `lib.isFunction` such that one path looks just like the old code. But I'm guessing that `lib.fix (_: attrs)` is negligible.
