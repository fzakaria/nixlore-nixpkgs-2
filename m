From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libz: init at unstable-2018-03-31
Date: Sat, 19 Aug 2023 01:40:15 +0000
Message-ID: <250075.patch.b80eb6fa9378@nixpkgs.nixlore.dev>
In-Reply-To: <250075@nixpkgs.nixlore.dev>
References: <250075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250075/commits/b80eb6fa9378b2b566e93015a4c40c393e12b2d4
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libz/default.nix | 30 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/libraries/libz/default.nix

diff --git a/pkgs/development/libraries/libz/default.nix b/pkgs/development/libraries/libz/default.nix
new file mode 100644
index 000000000000..6b3e1dacdc00
--- /dev/null
+++ b/pkgs/development/libraries/libz/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, unstableGitUpdater
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libz";
+  version = "unstable-2018-03-31";
+
+  src = fetchFromGitLab {
+    owner = "sortix";
+    repo = "libz";
+    rev = "752c1630421502d6c837506d810f7918ac8cdd27";
+    hash = "sha256-AQuZ0BOl1iP5Nub+tVwctlE2tfJe4Sq/KDGkjwBbsV4=";
+  };
+
+  outputs = [ "out" "dev" ];
+  outputDoc = "dev"; # single tiny man3 page
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    homepage = "https://sortix.org/libz/";
+    description = "A clean fork of zlib";
+    license = [ lib.licenses.zlib ];
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index feade4fff293..144f1b3a9603 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5745,6 +5745,8 @@ with pkgs;
 
   libxnd = callPackage ../development/libraries/libxnd { };
 
+  libz = callPackage ../development/libraries/libz { };
+
   libzbc = callPackage ../os-specific/linux/libzbc { };
 
   libzbd = callPackage ../os-specific/linux/libzbd { };
