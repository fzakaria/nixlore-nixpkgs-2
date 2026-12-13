From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/66] python3Packages.flask-mailman: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:12:06 +0000
Message-ID: <601992.patch.f366f30b1417@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/f366f30b1417e4b45a8516692b5aec5270c8d98c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-mailman/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/flask-mailman/default.nix b/pkgs/development/python-modules/flask-mailman/default.nix
index e839279660a4..977e5935eb4c 100644
--- a/pkgs/development/python-modules/flask-mailman/default.nix
+++ b/pkgs/development/python-modules/flask-mailman/default.nix
@@ -28,6 +28,8 @@ buildPythonPackage rec {
     mkdocs-material-extensions
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     aiosmtpd
     pytestCheckHook
