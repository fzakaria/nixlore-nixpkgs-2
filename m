From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-synapse.plugins.matrix-synapse-s3-storage-provider: init at 1.2.1
Date: Sun, 30 Apr 2023 22:13:46 +0000
Message-ID: <229192.patch.5a5721bab5bc@nixpkgs.nixlore.dev>
In-Reply-To: <229192@nixpkgs.nixlore.dev>
References: <229192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229192/commits/5a5721bab5bc03ad4c60d9eecc484308219793ef
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../matrix-synapse/plugins/default.nix        |  1 +
 .../plugins/s3-storage-provider.nix           | 33 +++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/servers/matrix-synapse/plugins/s3-storage-provider.nix

diff --git a/pkgs/servers/matrix-synapse/plugins/default.nix b/pkgs/servers/matrix-synapse/plugins/default.nix
index 7c77bf933c5c..1f35ae050241 100644
--- a/pkgs/servers/matrix-synapse/plugins/default.nix
+++ b/pkgs/servers/matrix-synapse/plugins/default.nix
@@ -5,5 +5,6 @@
   matrix-synapse-ldap3 = callPackage ./ldap3.nix { };
   matrix-synapse-mjolnir-antispam = callPackage ./mjolnir-antispam.nix { };
   matrix-synapse-pam = callPackage ./pam.nix { };
+  matrix-synapse-s3-storage-provider = callPackage ./s3-storage-provider.nix { };
   matrix-synapse-shared-secret-auth = callPackage ./shared-secret-auth.nix { };
 }
diff --git a/pkgs/servers/matrix-synapse/plugins/s3-storage-provider.nix b/pkgs/servers/matrix-synapse/plugins/s3-storage-provider.nix
new file mode 100644
index 000000000000..646dfc3728d1
--- /dev/null
+++ b/pkgs/servers/matrix-synapse/plugins/s3-storage-provider.nix
@@ -0,0 +1,33 @@
+{ lib, buildPythonPackage, fetchFromGitHub, matrix-synapse, twisted, humanize, boto3, tqdm }:
+
+buildPythonPackage rec {
+  pname = "matrix-synapse-s3-storage-provider";
+  version = "1.2.1";
+
+  src = fetchFromGitHub {
+    owner = "matrix-org";
+    repo = "synapse-s3-storage-provider";
+    rev = "v${version}";
+    sha256 = "sha256-92Xkq54jrUE2I9uVOxI72V9imLNU6K4JqDdOZb+4f+Y=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "humanize>=0.5.1,<0.6" "humanize>=0.5.1"
+  '';
+
+  doCheck = false;
+  pythonImportsCheck = [ "s3_storage_provider" ];
+
+  buildInputs = [ matrix-synapse ];
+  propagatedBuildInputs = [ twisted humanize boto3 tqdm ]
+    # for the s3_media_upload script
+    ++ matrix-synapse.propagatedBuildInputs;
+
+  meta = with lib; {
+    description = "Synapse storage provider to fetch and store media in Amazon S3";
+    homepage = "https://github.com/matrix-org/synapse-s3-storage-provider";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ yuka ];
+  };
+}
