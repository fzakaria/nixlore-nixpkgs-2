From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] default-crate-overrides.nix: fix gdk-pixbuf-sys
Date: Sat, 10 Sep 2022 02:02:39 +0000
Message-ID: <190607.patch.1f2ed0715c95@nixpkgs.nixlore.dev>
In-Reply-To: <190607@nixpkgs.nixlore.dev>
References: <190607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190607/commits/1f2ed0715c958adfbedbaf7b45665a06229094f4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default-crate-overrides.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index 2f2a08026edc..0a0a2939fb3d 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -110,7 +110,8 @@ in
   };
 
   gdk-pixbuf-sys = attrs: {
-    buildInputs = [ dbus-glib ];
+    nativeBuildInputs = [ pkg-config ];
+    buildInputs = [ dbus-glib gobject-introspection gdk-pixbuf ];
   };
 
   gdk-pixbuf = attrs: {
