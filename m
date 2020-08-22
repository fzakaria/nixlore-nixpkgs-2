From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] patch: apply removal of custom install command
Date: Sat, 22 Aug 2020 20:01:07 +0000
Message-ID: <96028.patch.b3b5a0597828@nixpkgs.nixlore.dev>
In-Reply-To: <96028@nixpkgs.nixlore.dev>
References: <96028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96028/commits/b3b5a059782812290f54e12ec9e0a971dc24e18e
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/picamera/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/picamera/default.nix b/pkgs/development/python-modules/picamera/default.nix
index 335d3d840735..c7a23652acce 100644
--- a/pkgs/development/python-modules/picamera/default.nix
+++ b/pkgs/development/python-modules/picamera/default.nix
@@ -15,6 +15,9 @@ buildPythonPackage rec {
     sha256 = "0l1y2qda7ighgm00c8cqajwscwmqac4svlsxm6k5bn7406m1a249";
   };
 
+  patches = [
+    https://github.com/waveform80/picamera/commit/c145015837caf512cdef777894b8c203998c1359.patch
+  ];
   propagatedBuildInputs = [ numpy ];
 
   meta = with lib; {
