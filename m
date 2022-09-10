From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] default-crate-overrides.nix: fix gio-sys
Date: Sat, 10 Sep 2022 02:01:33 +0000
Message-ID: <190606.patch.75b2c4b6e4e8@nixpkgs.nixlore.dev>
In-Reply-To: <190606@nixpkgs.nixlore.dev>
References: <190606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190606/commits/75b2c4b6e4e800ea05ed418351211b10f3db444b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default-crate-overrides.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index f6383af44e82..49d626b247a0 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -105,7 +105,8 @@ in
   };
 
   gio-sys = attrs: {
-    buildInputs = [ dbus-glib ];
+    buildInputs = [ glib dbus-glib ];
+    nativeBuildInputs = [ pkg-config ];
   };
 
   gdk-pixbuf-sys = attrs: {
