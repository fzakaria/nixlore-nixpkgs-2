From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/41] sort, deduplicate the patchShebangs-list
Date: Mon, 20 Jun 2022 12:26:03 +0000
Message-ID: <178320.patch.26d7f71e6ee9@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/26d7f71e6ee993d4bd9f753bfddeed0a769cf380
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index 3df0f8f1c095..a10b4480321f 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -109,14 +109,13 @@ in stdenv.mkDerivation {
       --replace BINARY_DIR}/lib BINARY_DIR}/lib/
 
     for A in \
-      base/thirdparty/glib/build/git_checkout/glib/gobject/glib-mkenums.in \
       base/thirdparty/glib/build/git_checkout/glib/glib/gtester-report.in \
+      base/thirdparty/glib/build/git_checkout/glib/gobject/glib-mkenums.in \
       base/thirdparty/glib/build/git_checkout/glib/gobject/tests/taptestrunner.py \
+      base/thirdparty/glib/build/git_checkout/glib/gobject/glib-genmarshal.in \
       base/thirdparty/glib/build/git_checkout/glib/gio/gio-querymodules-wrapper.py \
       base/thirdparty/glib/build/git_checkout/glib/gio/tests/gengiotypefuncs.py \
       base/thirdparty/glib/build/git_checkout/glib/gio/gdbus-2.0/codegen/gdbus-codegen.in \
-      base/thirdparty/glib/build/git_checkout/glib/gobject/glib-mkenums.in \
-      base/thirdparty/glib/build/git_checkout/glib/gobject/glib-genmarshal.in \
       ; do substituteInPlace $A --replace /usr/bin/env ${coreutils}/bin/env; done
     '';
 
