From: "Christian Harke" <christian.harke@bluecare.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pycaption: Disable tests
Date: Sat, 27 May 2023 12:00:08 +0000
Message-ID: <234418.patch.3dc913cc1b1f@nixpkgs.nixlore.dev>
In-Reply-To: <234418@nixpkgs.nixlore.dev>
References: <234418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234418/commits/3dc913cc1b1febe865e886e8cb151795ea4250e0
X-GitHub-Login: rake5k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a known issue with the test code in the upstream (see pbs/pycaption#304).
---
 pkgs/development/python-modules/pycaption/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pycaption/default.nix b/pkgs/development/python-modules/pycaption/default.nix
index ad1c7c1cec50..e1e1e37f0c65 100644
--- a/pkgs/development/python-modules/pycaption/default.nix
+++ b/pkgs/development/python-modules/pycaption/default.nix
@@ -38,6 +38,8 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  doCheck = false;
+
   meta = with lib; {
     changelog = "https://github.com/pbs/pycaption/blob/${version}/docs/changelog.rst";
     description = "Closed caption converter";
