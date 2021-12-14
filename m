From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: reenable jemalloc
Date: Tue, 14 Dec 2021 17:50:57 +0000
Message-ID: <150739.patch.27011c270be5@nixpkgs.nixlore.dev>
In-Reply-To: <150739@nixpkgs.nixlore.dev>
References: <150739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150739/commits/27011c270be5614491f1f2d63be7b21d86d6f3a0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bug is closed with milestone 95.0, so we should be safe to reenable
jemalloc.

Closes: #150674
---
 pkgs/applications/networking/browsers/firefox/common.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 041082484571..55612df38da8 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -27,9 +27,7 @@
 , ltoSupport ? (stdenv.isLinux && stdenv.is64bit), overrideCC, buildPackages
 , gssSupport ? true, libkrb5
 , pipewireSupport ? waylandSupport && webrtcSupport, pipewire
-# Workaround: disabled since currently jemalloc causes crashes with LLVM 13.
-# https://bugzilla.mozilla.org/show_bug.cgi?id=1741454
-, jemallocSupport ? false, jemalloc
+, jemallocSupport ? true, jemalloc
 
 ## privacy-related options
 
