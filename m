From: =?utf-8?q?Gunnar_=C3=9E=C3=B3r_Magn=C3=BAsson?= <gunnarm@tern.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] austin: init at 3.3.0
Date: Mon, 12 Sep 2022 09:37:46 +0000
Message-ID: <190904.patch.4f515f388f9e@nixpkgs.nixlore.dev>
In-Reply-To: <190904@nixpkgs.nixlore.dev>
References: <190904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190904/commits/4f515f388f9ee6d9903fcf1564a985412910bbaf
X-GitHub-Login: gunnihinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Austin is a Python frame stack sampler for CPython: https://github.com/P403n1x87/austin
---
 maintainers/maintainer-list.nix           |  6 ++++++
 pkgs/development/tools/austin/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 3 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/tools/austin/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d6bc60ea36bf..976c404984da 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4948,6 +4948,12 @@
       fingerprint = "5214 2D39 A7CE F8FA 872B  CA7F DE62 E1E2 A614 5556";
     }];
   };
+  gunnar = {
+    email = "gunnar@magnsson.io";
+    github = "gunnihinn";
+    githubId = 6123958;
+    name = "Gunnar Þór Magnússon";
+  };
   gp2112 = {
     email = "me@guip.dev";
     github = "gp2112";
diff --git a/pkgs/development/tools/austin/default.nix b/pkgs/development/tools/austin/default.nix
new file mode 100644
index 000000000000..13b2dc4b35b4
--- /dev/null
+++ b/pkgs/development/tools/austin/default.nix
@@ -0,0 +1,22 @@
+{ lib, stdenv, fetchFromGitHub, autoreconfHook }:
+
+stdenv.mkDerivation rec {
+  pname = "austin";
+  version = "3.3.0";
+
+  src = fetchFromGitHub {
+    owner = "P403n1x87";
+    repo = "austin";
+    rev = "v${version}";
+    sha256 = "12qy3qg7h51inj6sw19ncf6klw07mw55jxq3fv4anfi54b2kmz2r";
+  };
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  meta = with lib; {
+    description = "Python frame stack sampler for CPython";
+    homepage = "https://github.com/P403n1x87/austin";
+    maintainers = with maintainers; [ gunnar ];
+    license = licenses.gpl3Plus;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f9573d0632f2..92abfdda63ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24564,6 +24564,8 @@ with pkgs;
 
   air = callPackage ../development/tools/air { };
 
+  austin = callPackage ../development/tools/austin { };
+
   delve = callPackage ../development/tools/delve { };
 
   dep = callPackage ../development/tools/dep { };
