From: "Jacob Moody" <moody@posixcafe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pokegold: init at unstable-2023-08-15
Date: Fri, 18 Aug 2023 16:25:17 +0000
Message-ID: <249984.patch.70db2926ede3@nixpkgs.nixlore.dev>
In-Reply-To: <249984@nixpkgs.nixlore.dev>
References: <249984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249984/commits/70db2926ede35a3230da5c225aa7a053867c6e5c
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/pokegold/default.nix | 37 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/games/pokegold/default.nix

diff --git a/pkgs/games/pokegold/default.nix b/pkgs/games/pokegold/default.nix
new file mode 100644
index 000000000000..bf7d3bcc86ce
--- /dev/null
+++ b/pkgs/games/pokegold/default.nix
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
+  version = "unstable-2023-08-15";
+
+  src = fetchFromGitHub {
+    owner = "pret";
+    repo = "pokegold";
+    rev = "e06a6b1550abb88e24980493615e96393cd7ce98";
+    hash = "sha256-ZuhamUMKGHGam84a27YyYbpuVWnoH/Vo0E6sc3BSMPk=";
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
+    description = "Pokemon Gold/SIlver decomp";
+    homepage = "https://github.com/pret/pokegold/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ moody ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e56b17b4cb2d..63cc773d94e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34609,6 +34609,8 @@ with pkgs;
 
   pokefinder = qt6Packages.callPackage ../tools/games/pokefinder { };
 
+  pokegold = callPackage ../games/pokegold { };
+
   pokemonsay = callPackage ../tools/misc/pokemonsay { };
 
   pokered = callPackage ../games/pokered { };
