From: "Jacob Moody" <moody@posixcafe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pokered: init at unstable-2023-08-15
Date: Fri, 18 Aug 2023 16:25:15 +0000
Message-ID: <249984.patch.fe20b6838b8e@nixpkgs.nixlore.dev>
In-Reply-To: <249984@nixpkgs.nixlore.dev>
References: <249984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249984/commits/fe20b6838b8ec1f7ad4f13ae4f82ab1b17aa9f7c
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/pokered/default.nix  | 37 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/games/pokered/default.nix

diff --git a/pkgs/games/pokered/default.nix b/pkgs/games/pokered/default.nix
new file mode 100644
index 000000000000..89fe6c058ba2
--- /dev/null
+++ b/pkgs/games/pokered/default.nix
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
+  version = "unstable-2023-08-15";
+
+  src = fetchFromGitHub {
+    owner = "pret";
+    repo = "pokered";
+    rev = "fa18a75dc55c58505b7c643560bc7d8f1198995b";
+    hash = "sha256-+bRXXdrpmuQ3pwRVrKFx01CkfaSnr5GJuN5L3dl9szM=";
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
+    description = "Pokemon Red/Blue decomp";
+    homepage = "https://github.com/pret/pokered/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ moody ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3fa2eaa7fb32..7e92e3f30b62 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34609,6 +34609,8 @@ with pkgs;
 
   pokemonsay = callPackage ../tools/misc/pokemonsay { };
 
+  pokered = callPackage ../games/pokered { };
+
   polar-bookshelf = callPackage ../applications/misc/polar-bookshelf { };
 
   polar-bookshelf1 = callPackage ../applications/misc/polar-bookshelf1 { };
