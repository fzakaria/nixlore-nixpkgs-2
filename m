From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] devpi-server: set __darwinAllowLocalNetworking
Date: Wed, 26 May 2021 18:13:25 +0000
Message-ID: <124526.patch.2c8139ee6bb4@nixpkgs.nixlore.dev>
In-Reply-To: <124526@nixpkgs.nixlore.dev>
References: <124526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124526/commits/2c8139ee6bb48af40d4b4fc2c0f9d661eac3eec5
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

allowing tests to pass on sandboxed darwin

(cherry picked from commit 46e66614d9db4e1c8b1b3058642da191a4a1b291)
---
 pkgs/development/tools/devpi-server/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/devpi-server/default.nix b/pkgs/development/tools/devpi-server/default.nix
index 8a484a23349c..b5ddda9f08b1 100644
--- a/pkgs/development/tools/devpi-server/default.nix
+++ b/pkgs/development/tools/devpi-server/default.nix
@@ -55,6 +55,8 @@ python3Packages.buildPythonApplication rec {
     "TestMirrorIndexThings"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = with lib;{
     homepage = "http://doc.devpi.net";
     description = "Github-style pypi index server and packaging meta tool";
