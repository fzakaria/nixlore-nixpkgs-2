From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/66] python3Packages.uvicorn-worker: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:12:07 +0000
Message-ID: <601992.patch.8b2f83873995@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/8b2f83873995a6dfe9ec7ab53c7345da146879d5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uvicorn-worker/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/uvicorn-worker/default.nix b/pkgs/development/python-modules/uvicorn-worker/default.nix
index 28a680bc4ea3..304b242260a2 100644
--- a/pkgs/development/python-modules/uvicorn-worker/default.nix
+++ b/pkgs/development/python-modules/uvicorn-worker/default.nix
@@ -29,6 +29,8 @@ buildPythonPackage rec {
     uvicorn
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     gunicorn
     httpx
