From: "claymager" <claymager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_idris2:_0.3.0_=E2=86=92_0.4.0?=
Date: Thu, 24 Jun 2021 00:00:50 +0000
Message-ID: <127948.c867233375@nixpkgs.nixlore.dev>
In-Reply-To: <127948@nixpkgs.nixlore.dev>
References: <127948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127948#issuecomment-867233375
X-GitHub-Login: claymager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is the way default Idris2 wrappers get the local directory.
`sed 's/Darwin/FakeSystem/' -i bootstrap/*.sh` in the patchPhase would let you build the compiler, but I can't confirm that we can run any scheme executable produced by it. In `idris2-pkgs`, I also needed to patch the compiler outputs to make them run in Nix.

https://github.com/claymager/idris2-pkgs/commit/c92bb36974e10c1b49a50da90cc1a1179cdffee5
