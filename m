From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/66] python3Packages.aioftp: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:12:22 +0000
Message-ID: <601992.patch.cfd2d05459f3@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/cfd2d05459f3d425c36dc763fd7e98b08225d65b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioftp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/aioftp/default.nix b/pkgs/development/python-modules/aioftp/default.nix
index ee4c326d4214..bc946ea02652 100644
--- a/pkgs/development/python-modules/aioftp/default.nix
+++ b/pkgs/development/python-modules/aioftp/default.nix
@@ -29,6 +29,8 @@ buildPythonPackage rec {
     socks = [ siosocks ];
   };
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     async-timeout
     pytest-asyncio
