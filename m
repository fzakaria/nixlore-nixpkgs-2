From: "linsui" <linsui555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arkenfox-userjs: init ar 105.0
Date: Wed, 07 Sep 2022 13:02:58 +0000
Message-ID: <190127.patch.b955eb950483@nixpkgs.nixlore.dev>
In-Reply-To: <190127@nixpkgs.nixlore.dev>
References: <190127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190127/commits/b955eb950483e926bb412ff52205b1d509940b2c
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/arkenfox-userjs/default.nix | 29 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/data/misc/arkenfox-userjs/default.nix

diff --git a/pkgs/data/misc/arkenfox-userjs/default.nix b/pkgs/data/misc/arkenfox-userjs/default.nix
new file mode 100644
index 000000000000..7f9a9fbde687
--- /dev/null
+++ b/pkgs/data/misc/arkenfox-userjs/default.nix
@@ -0,0 +1,29 @@
+{ lib, fetchurl, stdenvNoCC }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "arkenfox-userjs";
+  version = "105.0";
+
+  src = fetchurl {
+    url = "https://github.com/arkenfox/user.js/raw/${version}/user.js";
+    hash = "sha256-4v5VcCj5h+pLZ7wt38AoWUQgg62qPGohWwmY6yNZZ/0=";
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    mkdir -p $out
+    ln -s ${src} $out/user.js
+    cp ${src} $out/user.cfg
+    substituteInPlace $out/user.cfg \
+      --replace "user_pref" "defaultPref"
+  '';
+
+  meta = with lib; {
+    description = "A comprehensive user.js template for configuration and hardening";
+    homepage = "https://github.com/arkenfox/user.js";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ linsui ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 547ca93ef8df..7af6b67e2af9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25650,6 +25650,8 @@ with pkgs;
 
   arc-theme = callPackage ../data/themes/arc { };
 
+  arkenfox-userjs = callPackage ../data/misc/arkenfox-userjs { };
+
   arkpandora_ttf = callPackage ../data/fonts/arkpandora { };
 
   aurulent-sans = callPackage ../data/fonts/aurulent-sans { };
