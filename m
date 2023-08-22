From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python310Packages.hwi: disable on unsupported Python releases
Date: Tue, 22 Aug 2023 05:21:52 +0000
Message-ID: <250673.patch.c5d339d789fd@nixpkgs.nixlore.dev>
In-Reply-To: <250673@nixpkgs.nixlore.dev>
References: <250673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250673/commits/c5d339d789fdced8f6a98e0f7078c2e21a2eb90d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hwi/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/hwi/default.nix b/pkgs/development/python-modules/hwi/default.nix
index 40b694414e9ff..b46396c117571 100644
--- a/pkgs/development/python-modules/hwi/default.nix
+++ b/pkgs/development/python-modules/hwi/default.nix
@@ -18,6 +18,8 @@ buildPythonPackage rec {
   version = "2.3.1";
   format = "setuptools";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = "bitcoin-core";
     repo = "HWI";
