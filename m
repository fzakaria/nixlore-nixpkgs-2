From: "Chris Mills" <7100370+chriscoffee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lilex: init at 2.200
Date: Wed, 05 Jul 2023 11:13:08 +0000
Message-ID: <241666.patch.bf18e524e2c4@nixpkgs.nixlore.dev>
In-Reply-To: <241666@nixpkgs.nixlore.dev>
References: <241666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241666/commits/bf18e524e2c4c2d7a8f56573585928b9f36f4030
X-GitHub-Login: chriscoffee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   |  1 +
 pkgs/data/fonts/lilex/default.nix | 34 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 3 files changed, 37 insertions(+)
 create mode 100644 pkgs/data/fonts/lilex/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d73b1ad119dd..118a6ef61e4a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19000,5 +19000,6 @@
     githubId = 	59917878;
     name = "Mathias Zhang";
   };
+
 }
 /* Keep the list alphabetically sorted. */
diff --git a/pkgs/data/fonts/lilex/default.nix b/pkgs/data/fonts/lilex/default.nix
new file mode 100644
index 000000000000..43aa54abcf29
--- /dev/null
+++ b/pkgs/data/fonts/lilex/default.nix
@@ -0,0 +1,34 @@
+{ lib, stdenvNoCC, fetchzip }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "lilex";
+  version = "2.200";
+
+  src = fetchzip {
+    url = "https://github.com/mishamyrt/Lilex/releases/download/${version}/Lilex.zip";
+    sha256 = "sha256-MPQfqCMFMjcAlMos1o4bC+I+cvQYwr2TjI4Q03QeuaQ=";
+    stripRoot = false;
+  };
+
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 variable/*.ttf -t $out/share/fonts/lilex
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Open source programming font";
+    longDescription = ''
+      Lilex is the modern programming font containing a set of ligatures for
+      common programming multi-character combinations.
+    '';
+    homepage = "https://github.com/mishamyrt/Lilex";
+
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ chriscoffee ];
+    platforms = lib.platforms; all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1613c7a2f075..23ff25fb13bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16359,6 +16359,8 @@ with pkgs;
 
   lessc = nodePackages.less;
 
+  lilex = callPackage ../data/fonts/lilex { };
+
   liquibase = callPackage ../development/tools/database/liquibase { };
 
   lizardfs = callPackage ../tools/filesystems/lizardfs { };
