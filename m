From: "Spencer Pogorzelski" <34356756+Scoder12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.lsqlite3complete: init at 0.9.5-1
Date: Mon, 08 Aug 2022 20:49:57 +0000
Message-ID: <185719.patch.2de512ca55e1@nixpkgs.nixlore.dev>
In-Reply-To: <185719@nixpkgs.nixlore.dev>
References: <185719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185719/commits/2de512ca55e1943e1fea9852e617bc4e7620026e
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/lua-packages.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 012a4d1e0c77..fb49a0e36882 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -104,6 +104,28 @@ in
     };
   };
 
+  lsqlite3complete = callPackage ({ fetchzip }:
+    buildLuarocksPackage {
+      pname = "lsqlite3complete";
+      version = "0.9.5-1";
+
+      src = fetchzip {
+        url =
+          "http://lua.sqlite.org/index.cgi/zip/lsqlite3_fsl09y.zip?uuid=fsl_9y";
+        extension = "zip";
+        hash = "sha256-lNiYaqZPw31Y8jzW8i7mETtRh9G3/q5EwckJeCg3EL8=";
+      };
+
+      propagatedBuildInputs = [ glibc.out ];
+      nativeBuildInputs = [ pkg-config ];
+
+      meta = {
+        homepage = "http://lua.sqlite.org/";
+        description = "A binding for Lua to the SQLite3 database library";
+        license.fullName = "MIT";
+      };
+    }) {};
+
   nfd = callPackage ../development/lua-modules/nfd {
     inherit (lib) maintainers;
     inherit (pkgs.gnome) zenity;
