From: "Pamplemousse" <xav.maso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wordringer: Correct build failure
Date: Wed, 16 Sep 2020 00:50:15 +0000
Message-ID: <98078.patch.6417f3b7c420@nixpkgs.nixlore.dev>
In-Reply-To: <98078@nixpkgs.nixlore.dev>
References: <98078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98078/commits/6417f3b7c420a33b3523978454ff308dd200fd58
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Pamplemousse <xav.maso@gmail.com>
---
 pkgs/applications/office/wordgrinder/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/office/wordgrinder/default.nix b/pkgs/applications/office/wordgrinder/default.nix
index f362761eddf1..215eb77c1aa1 100644
--- a/pkgs/applications/office/wordgrinder/default.nix
+++ b/pkgs/applications/office/wordgrinder/default.nix
@@ -12,11 +12,17 @@ stdenv.mkDerivation rec {
     sha256 = "08lnq5wmspfqdjmqm15gizcq0xr7mg4h62qhvwj63v0sd6ks1cal";
   };
 
+  # The `Makefile` uses a dedicated directory to store temporary artifacts.
+  # Override through `makeFlags` to ensure purity of the build.
+  objdir = "tmp/wg-build";
+
   makeFlags = [
+    "OBJDIR=./${objdir}"
     "PREFIX=$(out)"
   ];
 
   preBuild = stdenv.lib.optionalString stdenv.isLinux ''
+    mkdir -p ./${objdir}
     makeFlagsArray+=('XFT_PACKAGE=--cflags={} --libs={-lX11 -lXft}')
   '';
 
