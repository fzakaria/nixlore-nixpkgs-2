From: "Jacob Moody" <moody@posixcafe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pokecrystal: init at unstable-2023-08-16
Date: Fri, 18 Aug 2023 16:25:16 +0000
Message-ID: <249984.patch.d4155820dfc8@nixpkgs.nixlore.dev>
In-Reply-To: <249984@nixpkgs.nixlore.dev>
References: <249984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249984/commits/d4155820dfc8cd09f6d0eda749d7720d712dfc3c
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/pokecrystal/default.nix | 37 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/games/pokecrystal/default.nix

diff --git a/pkgs/games/pokecrystal/default.nix b/pkgs/games/pokecrystal/default.nix
new file mode 100644
index 000000000000..3b342bc45a60
--- /dev/null
+++ b/pkgs/games/pokecrystal/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, rgbds
+, unstableGitUpdater
+}:
+
+stdenv.mkDerivation {
+  pname = "pokecrystal";
+  version = "unstable-2023-08-16";
+
+  src = fetchFromGitHub {
+    owner = "pret";
+    repo = "pokecrystal";
+    rev = "0d899cbd3b318b50776aac0a4aafad6133a5e647";
+    hash = "sha256-dwtvNfpFHPeM5syCd9IUPRM/QDGFO//hNz59VaP4sao=";
+  };
+
+  strictDeps = true;
+  enableParallelBuilding = true;
+  nativeBuildInputs = [ rgbds ];
+
+  installPhase = ''
+    mkdir -p $out/rom/
+    cp pokecrystal.gbc $out/rom/
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Pokemon Crystal decomp";
+    homepage = "https://github.com/pret/pokecrystal/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ moody ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7e92e3f30b62..e56b17b4cb2d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34605,6 +34605,8 @@ with pkgs;
 
   poke = callPackage ../applications/editors/poke { };
 
+  pokecrystal = callPackage ../games/pokecrystal { };
+
   pokefinder = qt6Packages.callPackage ../tools/games/pokefinder { };
 
   pokemonsay = callPackage ../tools/misc/pokemonsay { };
