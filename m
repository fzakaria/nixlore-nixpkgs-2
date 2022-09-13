From: "Manuel Mendez" <github@i.m.mmlb.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skyspell: init at unstable-20220506
Date: Tue, 13 Sep 2022 15:12:03 +0000
Message-ID: <191078.patch.29d772a90d26@nixpkgs.nixlore.dev>
In-Reply-To: <191078@nixpkgs.nixlore.dev>
References: <191078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191078/commits/29d772a90d26af09649f646304fe93dc4c4d24ad
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/skyspell/default.nix | 43 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/tools/text/skyspell/default.nix

diff --git a/pkgs/tools/text/skyspell/default.nix b/pkgs/tools/text/skyspell/default.nix
new file mode 100644
index 000000000000..8937bd39841f
--- /dev/null
+++ b/pkgs/tools/text/skyspell/default.nix
@@ -0,0 +1,43 @@
+{
+  fetchgit,
+  lib,
+  rustPlatform,
+  hunspellDicts,
+  hunspellWithDicts,
+  enchant2,
+  pkg-config,
+  sqlite,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "skyspell";
+  version = "unstable-20220506";
+
+  src = fetchgit {
+    url = "https://git.sr.ht/~dmerej/skyspell";
+    rev = "dc2a58e30963a2922555e42231266b00020dfb8f";
+    sha256 = "sha256-3dHSZ/qCmm1qflYP/XBex9TftMZgUwaqHLjEMzS2j0w=";
+  };
+
+  cargoSha256 = "sha256-ofjqlENfZTspUjxbJx3PuhRxIVrZe397z+EKV6xDr/A=";
+  doCheck = false;
+
+  nativeBuildInputs = [
+    pkg-config
+    (hunspellWithDicts [hunspellDicts.en-us])
+  ];
+  buildInputs = [
+    (hunspellWithDicts [hunspellDicts.en-us])
+    enchant2
+    sqlite
+  ];
+  checkInputs = [
+    (hunspellWithDicts [hunspellDicts.en-us])
+  ];
+
+  meta = with lib; {
+    description = "Fast and handy spell checker for the command line";
+    homepage = "https://git.sr.ht/~dmerej/skyspell";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [mmlb];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0ee7a98fb28e..30c016ce8016 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1357,6 +1357,8 @@ with pkgs;
 
   sgrep = callPackage ../tools/text/sgrep { };
 
+  skyspell = callPackage ../tools/text/skyspell { };
+
   smbscan = callPackage ../tools/security/smbscan { };
 
   spectre-cli = callPackage ../tools/security/spectre-cli { };
