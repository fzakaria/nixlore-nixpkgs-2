From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] matrix-synapse.plugins.matrix-synapse-s3-storage-provider: use matrix-synapse-unwrapped
Date: Tue, 15 Aug 2023 07:02:52 +0000
Message-ID: <249278.patch.7e8a5f340398@nixpkgs.nixlore.dev>
In-Reply-To: <249278@nixpkgs.nixlore.dev>
References: <249278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249278/commits/7e8a5f3403981b0eba8c58c5dd116afaa43f6beb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/matrix-synapse/plugins/s3-storage-provider.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/matrix-synapse/plugins/s3-storage-provider.nix b/pkgs/servers/matrix-synapse/plugins/s3-storage-provider.nix
index 32e6a64f0001..42d62539b6b3 100644
--- a/pkgs/servers/matrix-synapse/plugins/s3-storage-provider.nix
+++ b/pkgs/servers/matrix-synapse/plugins/s3-storage-provider.nix
@@ -3,7 +3,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , humanize
-, matrix-synapse
+, matrix-synapse-unwrapped
 , pythonOlder
 , tqdm
 , twisted
@@ -29,7 +29,7 @@ buildPythonPackage rec {
   '';
 
   buildInputs = [
-    matrix-synapse
+    matrix-synapse-unwrapped
   ];
 
   propagatedBuildInputs = [
@@ -39,7 +39,7 @@ buildPythonPackage rec {
     twisted
   ]
   # For the s3_media_upload script
-  ++ matrix-synapse.propagatedBuildInputs;
+  ++ matrix-synapse-unwrapped.propagatedBuildInputs;
 
   # Tests need network access
   doCheck = false;
