From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] devpi-client: set __darwinAllowLocalNetworking
Date: Wed, 26 May 2021 18:13:24 +0000
Message-ID: <124526.patch.828cf19e1e02@nixpkgs.nixlore.dev>
In-Reply-To: <124526@nixpkgs.nixlore.dev>
References: <124526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124526/commits/828cf19e1e02d73dcd06b7c07d6897685b55d2be
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

allowing tests to pass on sandboxed darwin

(cherry picked from commit 995d2d87c838c9bd81bb94cf2efea9ec08523353)
---
 pkgs/development/tools/devpi-client/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/devpi-client/default.nix b/pkgs/development/tools/devpi-client/default.nix
index 5bca87337714..11fa78f1f02e 100644
--- a/pkgs/development/tools/devpi-client/default.nix
+++ b/pkgs/development/tools/devpi-client/default.nix
@@ -49,6 +49,8 @@ buildPythonApplication rec {
 
   LC_ALL = "en_US.UTF-8";
 
+  __darwinAllowLocalNetworking = true;
+
   meta = with lib; {
     homepage = "http://doc.devpi.net";
     description = "Client for devpi, a pypi index server and packaging meta tool";
