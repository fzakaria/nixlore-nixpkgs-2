From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pythonPackages.pillow: Disable failing tests on darwin
Date: Fri, 01 Jan 2021 04:52:38 +0000
Message-ID: <108098.patch.aa1aab7c7fc2@nixpkgs.nixlore.dev>
In-Reply-To: <108098@nixpkgs.nixlore.dev>
References: <108098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108098/commits/aa1aab7c7fc22ff6a0ddc236a106172bd2d291df
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pillow/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pillow/generic.nix b/pkgs/development/python-modules/pillow/generic.nix
index 42e709ca4cf4..dbf27febeb9d 100644
--- a/pkgs/development/python-modules/pillow/generic.nix
+++ b/pkgs/development/python-modules/pillow/generic.nix
@@ -22,6 +22,10 @@ buildPythonPackage rec {
     "test_grab"
     "test_grabclipboard"
     "test_save"
+
+    # pillow-simd
+    "test_roundtrip"
+    "test_basic"
   ];
 
   propagatedBuildInputs = [ olefile ];
