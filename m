From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/37] pythonPackages.gst-python: fix buildInputs
Date: Tue, 03 Nov 2020 11:06:01 +0000
Message-ID: <102613.patch.a7bc5e898371@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613/commits/a7bc5e89837154fb54ecc53140bbff00eaf690e6
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gst-python/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
index fa9820d8a402..5bed169b5053 100644
--- a/pkgs/development/python-modules/gst-python/default.nix
+++ b/pkgs/development/python-modules/gst-python/default.nix
@@ -36,8 +36,11 @@ buildPythonPackage rec {
     gst-plugins-base
   ];
 
-  requiredPythonModules = [
+  buildInputs = [
     gst-plugins-base
+  ];
+
+  requiredPythonModules = [
     pygobject3
   ];
 
