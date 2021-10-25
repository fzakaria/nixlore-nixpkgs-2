From: "uniquepointer" <uniquepointer@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] your-editor: init at 1203
Date: Mon, 25 Oct 2021 21:38:04 +0000
Message-ID: <142895.patch.fc25fa882eda@nixpkgs.nixlore.dev>
In-Reply-To: <142895@nixpkgs.nixlore.dev>
References: <142895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142895/commits/fc25fa882eda1666b96166002e8380d9139e42fb
X-GitHub-Login: uniquepointer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/your-editor/default.nix           | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/applications/editors/your-editor/default.nix

diff --git a/pkgs/applications/editors/your-editor/default.nix b/pkgs/applications/editors/your-editor/default.nix
new file mode 100644
index 000000000000..d9025c13b095
--- /dev/null
+++ b/pkgs/applications/editors/your-editor/default.nix
@@ -0,0 +1,36 @@
+{ pkgs, stdenv, fetchFromGitHub, lib, ... }:
+
+pkgs.stdenv.mkDerivation rec {
+  pname = "your-editor";
+  version = "1203";
+
+  rev = "608418f2037dc4ef5647e69fcef45302c50f138c";
+  src = fetchFromGitHub {
+    owner = "kammerdienerb";
+    repo = "yed";
+    rev = "608418f";
+    sha256 = "KqK2lcDTn91aCFJIDg+h+QsTrl7745So5aiKCxPkeh4=";
+  };
+
+  buildInputs = [
+  ];
+
+  configurePhase = ''
+    '';
+
+  buildPhase = ''
+    '';
+
+  installPhase = ''
+     patchShebangs install.sh
+    ./install.sh -p $out
+  '';
+
+  meta = with lib; {
+    description = "Your-editor (yed) is a small and simple terminal editor core that is meant to be extended through a powerful plugin architecture.";
+    homepage = "https://your-editor.org/";
+    license = with licenses; [ mit ];
+    platforms = platforms.linux;
+    maintainers = [ uniquepointer ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fad6cdb25d07..a4fae13e7c25 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33118,6 +33118,8 @@ with pkgs;
 
   yapesdl = callPackage ../misc/emulators/yapesdl { };
 
+  your-editor = callPackage ../applications/editors/your-editor { };
+
   x16-emulator = callPackage ../misc/emulators/commanderx16/emulator.nix { };
   x16-rom = callPackage ../misc/emulators/commanderx16/rom.nix { };
   x16-run = (callPackage ../misc/emulators/commanderx16/run.nix { }) {
