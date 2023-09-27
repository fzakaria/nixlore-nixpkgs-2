From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] python3Packages.google-cloud-bigquery: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:05:01 +0000
Message-ID: <257527.patch.06a974e038cb@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/06a974e038cbf290c35c43280ef0ac9337afad4f
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-bigquery/default.nix            | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/google-cloud-bigquery/default.nix b/pkgs/development/python-modules/google-cloud-bigquery/default.nix
index 7edbedb80c6a..cea07743717a 100644
--- a/pkgs/development/python-modules/google-cloud-bigquery/default.nix
+++ b/pkgs/development/python-modules/google-cloud-bigquery/default.nix
@@ -10,6 +10,7 @@
 , google-cloud-storage
 , google-cloud-testutils
 , google-resumable-media
+, packaging
 , grpcio
 , ipython
 , mock
@@ -39,6 +40,7 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
+    packaging
     grpcio
     google-api-core
     google-cloud-core
