From: "David Barroso" <dbarrosop@dravetech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pulumi-bin: added script to fetch latest plugin information
Date: Wed, 18 Aug 2021 08:46:25 +0000
Message-ID: <134624.patch.0ddd9aa43b36@nixpkgs.nixlore.dev>
In-Reply-To: <134624@nixpkgs.nixlore.dev>
References: <134624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134624/commits/0ddd9aa43b36e0b00ee0d16ca2aa0dc520387f9d
X-GitHub-Login: dbarrosop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi/get_latest_plugins.sh | 31 +++++++++++++++++++
 pkgs/tools/admin/pulumi/update.sh             |  3 +-
 2 files changed, 32 insertions(+), 2 deletions(-)
 create mode 100755 pkgs/tools/admin/pulumi/get_latest_plugins.sh

diff --git a/pkgs/tools/admin/pulumi/get_latest_plugins.sh b/pkgs/tools/admin/pulumi/get_latest_plugins.sh
new file mode 100755
index 000000000000..40f1d38a6386
--- /dev/null
+++ b/pkgs/tools/admin/pulumi/get_latest_plugins.sh
@@ -0,0 +1,31 @@
+#!/usr/bin/env bash
+
+plugins=(
+    "auth0"
+    "aws"
+    "cloudflare"
+    "consul"
+    "datadog"
+    "digitalocean"
+    "docker"
+    "equinix-metal"
+    "gcp"
+    "github"
+    "gitlab"
+    "hcloud"
+    "kubernetes"
+    "linode"
+    "mailgun"
+    "mysql"
+    "openstack"
+    "postgresql"
+    "random"
+    "vault"
+    "vsphere"
+)
+
+
+for plug in "${plugins[@]}"; do
+    version=$(curl -s https://api.github.com/repos/pulumi/pulumi-${plug}/releases/latest | jq -r .tag_name)
+    echo "    \"${plug}=${version}\""
+done
diff --git a/pkgs/tools/admin/pulumi/update.sh b/pkgs/tools/admin/pulumi/update.sh
index 48fc88228685..fbc60a51cf92 100755
--- a/pkgs/tools/admin/pulumi/update.sh
+++ b/pkgs/tools/admin/pulumi/update.sh
@@ -5,8 +5,7 @@
 # https://www.pulumi.com/docs/get-started/install/versions/
 VERSION="3.10.0"
 
-# Grab latest release ${VERSION} from
-# https://github.com/pulumi/pulumi-${NAME}/releases
+# Grab latest release ${VERSION} using get_latest_plugins.sh
 plugins=(
     "auth0=2.2.0"
     "aws=4.15.0"
