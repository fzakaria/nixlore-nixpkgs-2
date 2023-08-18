From: "Jacob Moody" <moody@posixcafe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pokeyellow: init at unstable-2023-07-16
Date: Fri, 18 Aug 2023 16:25:18 +0000
Message-ID: <249984.patch.6b9835b6dcc4@nixpkgs.nixlore.dev>
In-Reply-To: <249984@nixpkgs.nixlore.dev>
References: <249984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249984/commits/6b9835b6dcc4705cc666c188ccbceff7101acbdd
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/pokeyellow/default.nix | 37 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/games/pokeyellow/default.nix

diff --git a/pkgs/games/pokeyellow/default.nix b/pkgs/games/pokeyellow/default.nix
new file mode 100644
index 000000000000..0010c9509bc6
--- /dev/null
+++ b/pkgs/games/pokeyellow/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, rgbds
+, unstableGitUpdater
+}:
+
+stdenv.mkDerivation {
+  pname = "pokered";
+  version = "unstable-2023-07-16";
+
+  src = fetchFromGitHub {
+    owner = "pret";
+    repo = "pokeyellow";
+    rev = "613e1c64bd9668f996bb42ead52eabf1ae45a660";
+    hash = "sha256-uUUBkSGkZrQtigIwaaCTty3hHj2d94TFC2AFZeTZev4=";
+  };
+
+  strictDeps = true;
+  enableParallelBuilding = true;
+  nativeBuildInputs = [ rgbds ];
+
+  installPhase = ''
+    mkdir -p $out/rom/
+    cp poke*.gbc $out/rom/
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Pokemon Yellow decomp";
+    homepage = "https://github.com/pret/pokeyellow/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ moody ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 63cc773d94e6..b0b17923edc5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34615,6 +34615,8 @@ with pkgs;
 
   pokered = callPackage ../games/pokered { };
 
+  pokeyellow = callPackage ../games/pokeyellow { };
+
   polar-bookshelf = callPackage ../applications/misc/polar-bookshelf { };
 
   polar-bookshelf1 = callPackage ../applications/misc/polar-bookshelf1 { };
