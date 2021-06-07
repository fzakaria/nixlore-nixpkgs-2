From: "Ian Henry" <ianthehenry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3: set an explicit high priority
Date: Mon, 07 Jun 2021 02:36:06 +0000
Message-ID: <126038.patch.259b3b589dec@nixpkgs.nixlore.dev>
In-Reply-To: <126038@nixpkgs.nixlore.dev>
References: <126038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126038/commits/259b3b589dec9090deb0949d685531bc9c80aa2d
X-GitHub-Login: ianthehenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently there are multiple derivations named python3, none of which have an
explicit meta.priority. This means that nix-env -i python3 will give a
different result than nix-env -iA nixpkgs.python3, and nix-env -u is not useful
when you have nixpkgs.python3 installed.

So we explicitly raise the priority of nixpkgs.python3, so that nix-env -i
python3 will no longer try to install an alpha version of python3 just because
it has a higher version number.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 51ecb47c34a8..e52cf785ff14 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12355,7 +12355,7 @@ in
   # When switching these sets, please update docs at ../../doc/languages-frameworks/python.md
   python = python2;
   python2 = python27;
-  python3 = python38;
+  python3 = python38.overrideAttrs lib.hiPrio;
   pypy = pypy2;
   pypy2 = pypy27;
   pypy3 = pypy36;
