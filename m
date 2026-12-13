From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/66] python3Packages.fitbit-web-api: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:12:20 +0000
Message-ID: <601992.patch.437d91a56205@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/437d91a56205d8964a82a1ed8fbb1215ccd70d10
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fitbit-web-api/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/fitbit-web-api/default.nix b/pkgs/development/python-modules/fitbit-web-api/default.nix
index a5bc5ca0e787..180efbe2e6e0 100644
--- a/pkgs/development/python-modules/fitbit-web-api/default.nix
+++ b/pkgs/development/python-modules/fitbit-web-api/default.nix
@@ -38,6 +38,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "fitbit_web_api" ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     pytest-aiohttp
     pytestCheckHook
