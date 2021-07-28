From: "Phillip Cloud" <cpcloud@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] google-compute-engine: disable for pythons < 3.6
Date: Wed, 28 Jul 2021 01:14:08 +0000
Message-ID: <131756.patch.4ea539c3817d@nixpkgs.nixlore.dev>
In-Reply-To: <131756@nixpkgs.nixlore.dev>
References: <131756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131756/commits/4ea539c3817d325cf41cab9a202b270781ead26e
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/google-compute-engine/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/virtualization/google-compute-engine/default.nix b/pkgs/tools/virtualization/google-compute-engine/default.nix
index c0bcf4f6de34..adca4ce13f0e 100644
--- a/pkgs/tools/virtualization/google-compute-engine/default.nix
+++ b/pkgs/tools/virtualization/google-compute-engine/default.nix
@@ -14,6 +14,7 @@
 buildPythonPackage rec {
   pname = "google-compute-engine";
   version = "20190124";
+  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "GoogleCloudPlatform";
