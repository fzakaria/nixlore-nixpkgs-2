From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] google-compute-engine: fix imports check and set doCheck back to false
Date: Mon, 05 Apr 2021 10:59:10 +0000
Message-ID: <118585.patch.58dfe324776f@nixpkgs.nixlore.dev>
In-Reply-To: <118585@nixpkgs.nixlore.dev>
References: <118585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118585/commits/58dfe324776f9fca8896e0cc837f22a995b63c48
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/google-compute-engine/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/virtualization/google-compute-engine/default.nix b/pkgs/tools/virtualization/google-compute-engine/default.nix
index 4ec8fc112e80..ad187544aea2 100644
--- a/pkgs/tools/virtualization/google-compute-engine/default.nix
+++ b/pkgs/tools/virtualization/google-compute-engine/default.nix
@@ -51,7 +51,8 @@ buildPythonPackage rec {
     patchShebangs $out/bin/*
   '';
 
-  pythonImportsCheck = [ "import google_compute_engine" ];
+  doCheck = false;
+  pythonImportsCheck = [ "google_compute_engine" ];
 
   meta = with lib; {
     description = "Google Compute Engine tools and services";
