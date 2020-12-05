From: "ishan" <ishan365.ia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] wf-config: init at 0.6.0
Date: Sat, 05 Dec 2020 13:04:21 +0000
Message-ID: <105970.patch.44cd84a4531f@nixpkgs.nixlore.dev>
In-Reply-To: <105970@nixpkgs.nixlore.dev>
References: <105970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105970/commits/44cd84a4531fbff00893ee52a9528bf8a1fc262f
X-GitHub-Login: ishan9299
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/wfconfig/default.nix            | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/libraries/wfconfig/default.nix

diff --git a/pkgs/development/libraries/wfconfig/default.nix b/pkgs/development/libraries/wfconfig/default.nix
new file mode 100644
index 000000000000..4bbdcc7e4f60
--- /dev/null
+++ b/pkgs/development/libraries/wfconfig/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchFromGitHub
+, glm, libxml2, libevdev
+, meson, pkg-config, ninja
+}:
+
+
+stdenv.mkDerivation rec {
+  pname = "wf-config";
+  version = "ec865db3cf932f530adbdd1ea8d1e5b00d25f7a9";
+
+  src = fetchFromGitHub {
+    owner = "ammen99";
+    repo = "wf-config";
+    rev = version;
+    sha256 = "sha256-JSWdr+Q7kNByKMd6nB3ep/7U87hMSWqgbhYRFGP7Lqw=";
+  };
+
+  nativeBuildInputs = [ pkg-config meson ninja ];
+
+  buildInputs = [
+    glm
+    libxml2
+    libevdev
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "A library for managing configuration files, written for wayfire";
+    homepage    = "https://wayfire.org/";
+    license     = licenses.mit;
+    platforms   = platforms.linux;
+    maintainers = with maintainers; [ ishan9299 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 512ba7617d6b..4612dc0b0cb8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15471,6 +15471,8 @@ in
 
   mkLibsForQt5 = self: with self; {
 
+  wf-config = callPackage ../development/libraries/wfconfig {};
+
     ### KDE FRAMEWORKS
 
     inherit (kdeFrameworks.override { libsForQt5 = self; })
