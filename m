From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] matrix-synapse.plugins.matrix-synapse-s3-storage-provider: add format
Date: Tue, 15 Aug 2023 07:02:51 +0000
Message-ID: <249278.patch.86655c6b75c7@nixpkgs.nixlore.dev>
In-Reply-To: <249278@nixpkgs.nixlore.dev>
References: <249278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249278/commits/86655c6b75c749d8a30ef19eff1a6499996f84af
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on unsupported Python releases
---
 pkgs/servers/matrix-synapse/plugins/s3-storage-provider.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/matrix-synapse/plugins/s3-storage-provider.nix b/pkgs/servers/matrix-synapse/plugins/s3-storage-provider.nix
index 58be711efd76..32e6a64f0001 100644
--- a/pkgs/servers/matrix-synapse/plugins/s3-storage-provider.nix
+++ b/pkgs/servers/matrix-synapse/plugins/s3-storage-provider.nix
@@ -4,6 +4,7 @@
 , fetchFromGitHub
 , humanize
 , matrix-synapse
+, pythonOlder
 , tqdm
 , twisted
 }:
@@ -11,6 +12,9 @@
 buildPythonPackage rec {
   pname = "matrix-synapse-s3-storage-provider";
   version = "1.2.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "matrix-org";
