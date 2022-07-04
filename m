From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] offensive-azure: relax python-whois constraint
Date: Mon, 04 Jul 2022 14:11:18 +0000
Message-ID: <180119.patch.98d3deb52405@nixpkgs.nixlore.dev>
In-Reply-To: <180119@nixpkgs.nixlore.dev>
References: <180119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180119/commits/98d3deb5240538c0c601d81e618434de84146e9a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/offensive-azure/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/offensive-azure/default.nix b/pkgs/tools/security/offensive-azure/default.nix
index 9d320d081c22..78d254fbbca0 100644
--- a/pkgs/tools/security/offensive-azure/default.nix
+++ b/pkgs/tools/security/offensive-azure/default.nix
@@ -38,7 +38,8 @@ python3.pkgs.buildPythonApplication rec {
   postPatch = ''
     # Use default Python module
     substituteInPlace pyproject.toml \
-      --replace 'uuid = "^1.30"' ""
+      --replace 'uuid = "^1.30"' "" \
+      --replace 'python-whois = "^0.7.3"' 'python-whois = "*"'
   '';
 
   pythonImportsCheck = [
