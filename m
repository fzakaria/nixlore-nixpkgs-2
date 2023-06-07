From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recoll: simplify --with{out}-inotify expression
Date: Wed, 07 Jun 2023 17:41:29 +0000
Message-ID: <236487.patch.68fd5ff3499e@nixpkgs.nixlore.dev>
In-Reply-To: <236487@nixpkgs.nixlore.dev>
References: <236487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236487/commits/68fd5ff3499e824108491df1f79312c0e6b4f6ec
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This cleanup commit uses `lib.withFeature` to simplify the
expression for recoll's `--with{out}-inotify` flags.
---
 pkgs/applications/search/recoll/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/search/recoll/default.nix b/pkgs/applications/search/recoll/default.nix
index cccb5680042d..8f853fe55ec6 100644
--- a/pkgs/applications/search/recoll/default.nix
+++ b/pkgs/applications/search/recoll/default.nix
@@ -51,11 +51,9 @@ mkDerivation rec {
   ] ++ lib.optionals (!withGui) [
     "--disable-qtgui"
     "--disable-x11mon"
-  ] ++ (if stdenv.isLinux then [
-    "--with-inotify"
-  ] else [
-    "--without-inotify"
-  ]);
+  ] ++ [
+    (lib.withFeature stdenv.isLinux "inotify")
+  ];
 
   env.NIX_CFLAGS_COMPILE = toString [ "-DNIXPKGS" ];
 
