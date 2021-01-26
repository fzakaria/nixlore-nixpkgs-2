From: "Anna Kudriavtsev" <anna328p@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] byrd: init at git-20200312
Date: Tue, 26 Jan 2021 04:30:26 +0000
Message-ID: <110831.patch.4b01132b14eb@nixpkgs.nixlore.dev>
In-Reply-To: <110831@nixpkgs.nixlore.dev>
References: <110831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110831/commits/4b01132b14eb8b69619c79c8955604786bde9b93
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../terminal-emulators/byrd/default.nix       | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/applications/terminal-emulators/byrd/default.nix

diff --git a/pkgs/applications/terminal-emulators/byrd/default.nix b/pkgs/applications/terminal-emulators/byrd/default.nix
new file mode 100644
index 000000000000..2bb77f301e6b
--- /dev/null
+++ b/pkgs/applications/terminal-emulators/byrd/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchFromGitHub, vte, libconfig, glib, pkg-config }:
+
+stdenv.mkDerivation {
+  pname = "byrd";
+  version = "1.3.2";
+
+  src = fetchFromGitHub {
+    owner = "Flyken271";
+    repo = "Byrd";
+    rev = "b65b677ea504592e4d3b45c32bb75342e03956f5";
+    sha256 = "1d575bly2ywgp8nmsddr976i5w3nvh23h8lak2n4m2rjmm3n9wxg";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ vte glib libconfig ];
+
+  buildPhase = ''
+    gcc main.c -o byrd $(pkg-config --libs --cflags vte-2.91 libconfig)
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    install -m 0755 -t $out/bin byrd
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A simple and easy terminal for Linux written in C";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ anna328p ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2e37677aca30..75df629d5475 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -743,6 +743,8 @@ in
 
   archi = callPackage ../tools/misc/archi { };
 
+  byrd = callPackage ../applications/terminal-emulators/byrd {};
+
   cool-retro-term = libsForQt5.callPackage ../applications/terminal-emulators/cool-retro-term { };
 
   eterm = callPackage ../applications/terminal-emulators/eterm { };
