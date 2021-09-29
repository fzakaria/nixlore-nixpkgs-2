From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] mandoc: use symlinks for executables and man pages
Date: Wed, 29 Sep 2021 08:29:05 +0000
Message-ID: <139856.patch.c13868375720@nixpkgs.nixlore.dev>
In-Reply-To: <139856@nixpkgs.nixlore.dev>
References: <139856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139856/commits/c138683757201c58a2de1106af7392cc09402493
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Symlinks are quite heavily used in nixpkgs and easier to reason about
than hardlinks, so using them seems good for consistency.
---
 pkgs/tools/misc/mandoc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/mandoc/default.nix b/pkgs/tools/misc/mandoc/default.nix
index 59e008c78faf..8e8d1dd334d6 100644
--- a/pkgs/tools/misc/mandoc/default.nix
+++ b/pkgs/tools/misc/mandoc/default.nix
@@ -36,6 +36,8 @@ stdenv.mkDerivation rec {
     OSNAME="NixOS"
     PREFIX="$out"
     LD_OHASH="-lutil"
+    # Use symlinks instead of hardlinks (more commonly used in nixpkgs)
+    LN="ln -sf"
     CC=${stdenv.cc.targetPrefix}cc
     AR=${stdenv.cc.bintools.targetPrefix}ar
     # Bypass the locale(1)-based check for UTF-8 support since it causes trouble:
