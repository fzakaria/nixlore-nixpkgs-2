From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pyzy: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 19:50:46 +0000
Message-ID: <601503.patch.1e9d53844fd7@nixpkgs.nixlore.dev>
In-Reply-To: <601503@nixpkgs.nixlore.dev>
References: <601503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601503/commits/1e9d53844fd7e1c1c256cebaa16114571b678361
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyzy/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/py/pyzy/package.nix b/pkgs/by-name/py/pyzy/package.nix
index fdfac580ad86..91eebe533af3 100644
--- a/pkgs/by-name/py/pyzy/package.nix
+++ b/pkgs/by-name/py/pyzy/package.nix
@@ -22,10 +22,15 @@ stdenv.mkDerivation {
     hash = "sha256-OiFdog34kjmgF2DCnA8LjlZseZPQ8iCYQD4HZKNnCVU=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
     python3
+    glib # AM_PATH_GLIB_2_0
+    sqlite # sqlite3 creates android.db
   ];
 
   buildInputs = [
