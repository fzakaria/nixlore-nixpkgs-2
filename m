From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmux: apply patch for CVE-2020-27347
Date: Thu, 05 Nov 2020 16:04:30 +0000
Message-ID: <102941.patch.e138b425eaf0@nixpkgs.nixlore.dev>
In-Reply-To: <102941@nixpkgs.nixlore.dev>
References: <102941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102941/commits/e138b425eaf0043f730763eed653088ef364293f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a buffer overflow in the escape sequence parser.

Fixes: CVE-2020-27347
---
 pkgs/tools/misc/tmux/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/tools/misc/tmux/default.nix b/pkgs/tools/misc/tmux/default.nix
index 1aa221bd59e3..eab5c69f317e 100644
--- a/pkgs/tools/misc/tmux/default.nix
+++ b/pkgs/tools/misc/tmux/default.nix
@@ -1,5 +1,6 @@
 { stdenv
 , fetchFromGitHub
+, fetchpatch
 , autoreconfHook
 , pkgconfig
 , makeWrapper
@@ -32,6 +33,14 @@ stdenv.mkDerivation rec {
     sha256 = "0y9lv1yr0x50v3k70vzkc8hfr7yijlsi30p7dr7i8akp3lwmmc7h";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2020-27347.patch";
+      url = "https://github.com/tmux/tmux/commit/a868bacb46e3c900530bed47a1c6f85b0fbe701c.patch";
+      sha256 = "1mxvrs2vm52as128riddvxgzqbx1zrjs38n3gvjyl2p9h6xp5k4k";
+    })
+  ];
+
   nativeBuildInputs = [
     pkgconfig
     autoreconfHook
