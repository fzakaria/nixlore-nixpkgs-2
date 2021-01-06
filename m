From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] pythonPackage.uvicorn Fix tests on darwin
Date: Wed, 06 Jan 2021 18:46:05 +0000
Message-ID: <108602.patch.e53d8233377d@nixpkgs.nixlore.dev>
In-Reply-To: <108602@nixpkgs.nixlore.dev>
References: <108602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108602/commits/e53d8233377d4ede2280264ecb753e4b0aeda03d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uvicorn/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/uvicorn/default.nix b/pkgs/development/python-modules/uvicorn/default.nix
index c184e62bfe78..36e8b12929e0 100644
--- a/pkgs/development/python-modules/uvicorn/default.nix
+++ b/pkgs/development/python-modules/uvicorn/default.nix
@@ -51,6 +51,8 @@ buildPythonPackage rec {
 
   doCheck = !stdenv.isDarwin;
 
+  __darwinAllowLocalNetworking = true;
+
   pytestFlagsArray = [
     # watchgod required the watchgod package, which isn't available in nixpkgs
     "--ignore=tests/supervisors/test_reload.py"
