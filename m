From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] volumeicon: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:48:37 +0000
Message-ID: <601570.patch.0ad48980ee5a@nixpkgs.nixlore.dev>
In-Reply-To: <601570@nixpkgs.nixlore.dev>
References: <601570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601570/commits/0ad48980ee5a93792cbe29b52e10288d41df7f24
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/volumeicon/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/vo/volumeicon/package.nix b/pkgs/by-name/vo/volumeicon/package.nix
index 525a655ec39e..df42a1cfa093 100644
--- a/pkgs/by-name/vo/volumeicon/package.nix
+++ b/pkgs/by-name/vo/volumeicon/package.nix
@@ -3,6 +3,7 @@
   lib,
   stdenv,
   autoreconfHook,
+  glib,
   intltool,
   pkg-config,
   gtk3,
@@ -21,8 +22,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-zYKC7rOoLf08rV4B43TrGNBcXfSBFxWZCe9bQD9JzaA";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
+    glib # AM_GLIB_GNU_GETTEXT
     intltool
     pkg-config
   ];
