From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/66] python3Packages.scim2-tester: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:12:27 +0000
Message-ID: <601992.patch.920590bf9683@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/920590bf9683afb5ef65cdd8731820dc72f3b196
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scim2-tester/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/scim2-tester/default.nix b/pkgs/development/python-modules/scim2-tester/default.nix
index 0f2d1b1c6329..5673788cd32c 100644
--- a/pkgs/development/python-modules/scim2-tester/default.nix
+++ b/pkgs/development/python-modules/scim2-tester/default.nix
@@ -35,6 +35,8 @@ buildPythonPackage rec {
     scim2-models
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     pytestCheckHook
     pytest-scim2-server
