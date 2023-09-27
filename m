From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] python3Packages.coinmetrics-api-client: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:04:32 +0000
Message-ID: <257527.patch.f834306b168b@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/f834306b168bb223332afa8c33ad361ad729876d
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/coinmetrics-api-client/default.nix         | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/coinmetrics-api-client/default.nix b/pkgs/development/python-modules/coinmetrics-api-client/default.nix
index 967bcab909d4..3a1965865807 100644
--- a/pkgs/development/python-modules/coinmetrics-api-client/default.nix
+++ b/pkgs/development/python-modules/coinmetrics-api-client/default.nix
@@ -55,6 +55,10 @@ buildPythonPackage rec {
   ] ++ passthru.optional-dependencies.pandas;
 
   pythonImportsCheck = [
+    "coinmetrics.data_exporter"
+  ];
+  pythonImportsExtrasCheck = [
+    # requires pandas
     "coinmetrics.api_client"
   ];
 
