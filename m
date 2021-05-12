From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] xorg.xorgserver: patch CVE-2021-3472
Date: Wed, 12 May 2021 18:27:03 +0000
Message-ID: <122750.patch.68e1d0bf8d50@nixpkgs.nixlore.dev>
In-Reply-To: <122750@nixpkgs.nixlore.dev>
References: <122750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122750/commits/68e1d0bf8d5066139105ad73d0d65845fb4fc953
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lists.x.org/archives/xorg-announce/2021-April/003080.html
On master we updated through PR #119340 but here I felt more like
a minimalist approach, as the upstream patch is tiny and 20.09 only has
a few months of support left anyway.
---
 pkgs/servers/x11/xorg/overrides.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 31bf30de72e3..f42aeff13844 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -631,6 +631,13 @@ self: super:
         ];
         postInstall = ":"; # prevent infinite recursion
       });
+      commonPatches = [
+        (fetchpatch {
+          name = "CVE-2021-3472.patch";
+          url = "https://gitlab.freedesktop.org/xorg/xserver/-/commit/7aaf54a18.diff";
+          sha256 = "0h5a2p4rg2i7mzpzacn6fcfs0b1hh80ygllypcbzz4nnnkm04b80";
+        })
+      ];
     in
       if (!isDarwin)
       then {
@@ -642,6 +649,7 @@ self: super:
         prePatch = stdenv.lib.optionalString stdenv.hostPlatform.isMusl ''
           export CFLAGS+=" -D__uid_t=uid_t -D__gid_t=gid_t"
         '';
+        patches = commonPatches;
         configureFlags = [
           "--enable-kdrive"             # not built by default
           "--enable-xephyr"
@@ -676,7 +684,7 @@ self: super:
           libAppleWM xorgproto
         ];
 
-        patches = [
+        patches = commonPatches ++ [
           # XQuartz patchset
           (fetchpatch {
             url = "https://github.com/XQuartz/xorg-server/commit/e88fd6d785d5be477d5598e70d105ffb804771aa.patch";
