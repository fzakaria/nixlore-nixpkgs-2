From: "Marco A L Barbosa" <malbarbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] init: pgzero at 1.2.1
Date: Thu, 09 Jun 2022 13:36:43 +0000
Message-ID: <177034.patch.5aebc97fe37b@nixpkgs.nixlore.dev>
In-Reply-To: <177034@nixpkgs.nixlore.dev>
References: <177034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177034/commits/5aebc97fe37beeb6381882e094e970126c4263ae
X-GitHub-Login: malbarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pgzero/default.nix         | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/pgzero/default.nix

diff --git a/pkgs/development/python-modules/pgzero/default.nix b/pkgs/development/python-modules/pgzero/default.nix
new file mode 100644
index 000000000000..cbca247d9dd1
--- /dev/null
+++ b/pkgs/development/python-modules/pgzero/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pygame
+, numpy
+}:
+
+buildPythonPackage rec {
+  pname = "pgzero";
+  version = "1.2.1";
+
+  src = fetchFromGitHub {
+    owner = "lordmauve";
+    repo = "pgzero";
+    rev = version;
+    sha256 = "O3fQCs8lwyF42N2vmlJvkk/UqsNS3T4geDiHZj9lS3M=";
+  };
+
+  postPatch= ''
+    rm test/test_screen.py test/test_actor.py test/test_sound_formats.py
+  '';
+
+  propagatedBuildInputs = [ numpy pygame ];
+
+  meta = with lib; {
+    description = "A zero-boilerplate games programming framework for Python 3, based on Pygame.";
+    homepage = "https://github.com/lordmauve/pgzero";
+    license = with licenses; [ lgpl3 ];
+    maintainers = with maintainers; [ malbarbo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c3e4656a43ec..d028ee32695c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6421,6 +6421,8 @@ in {
 
   pgspecial = callPackage ../development/python-modules/pgspecial { };
 
+  pgzero = callPackage ../development/python-modules/pgzero { };
+
   phe = callPackage ../development/python-modules/phe { };
 
   phik = callPackage ../development/python-modules/phik { };
