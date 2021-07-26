From: "Lucas Ransan" <lucas@ransan.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ogre-caelum: init at unstable-2021-05-10
Date: Mon, 26 Jul 2021 09:53:35 +0000
Message-ID: <131564.patch.11bfb63a02f4@nixpkgs.nixlore.dev>
In-Reply-To: <131564@nixpkgs.nixlore.dev>
References: <131564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131564/commits/11bfb63a02f4fc4d92a7eb1ab679b57533194992
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/ogre-caelum/default.nix         | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/libraries/ogre-caelum/default.nix

diff --git a/pkgs/development/libraries/ogre-caelum/default.nix b/pkgs/development/libraries/ogre-caelum/default.nix
new file mode 100644
index 000000000000..95b9b7aec3cd
--- /dev/null
+++ b/pkgs/development/libraries/ogre-caelum/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, lib, fetchFromGitHub, cmake, pkg-config, ogre }:
+
+stdenv.mkDerivation rec {
+  pname = "ogre-caelum";
+  version = "unstable-2021-05-10";
+
+  src = fetchFromGitHub {
+    owner = "OGRECave";
+    repo = pname;
+    rev = "94913d2040a41148c14001c33a0bdc0f100842f8";
+    sha256 = "rNkBTbGztqW/9ROTLgJ1gsyQ0S+JNSRIL1ZWHLhw+MU=";
+  };
+
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [ ogre ];
+
+  meta = with lib; {
+    description = "Plugin for OGRE for rendering of dynamic and realistic skies";
+    homepage = "https://wiki.ogre3d.org/Caelum";
+    maintainers = with maintainers; [ luc65r ];
+    license = licenses.mit;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 18e934c8b1e6..2aa524f3a6aa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17710,6 +17710,7 @@ in
   ogre1_10 = callPackage ../development/libraries/ogre/1.10.x.nix {};
 
   ogrepaged = callPackage ../development/libraries/ogrepaged { };
+  ogre-caelum = callPackage ../development/libraries/ogre-caelum { };
 
   olm = callPackage ../development/libraries/olm { };
 
