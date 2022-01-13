From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] chore: require a github token
Date: Thu, 13 Jan 2022 12:18:58 +0000
Message-ID: <154880.patch.b62eae804f80@nixpkgs.nixlore.dev>
In-Reply-To: <154880@nixpkgs.nixlore.dev>
References: <154880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154880/commits/b62eae804f80681e97f701640eaae76e5f9febf7
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi/update.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/admin/pulumi/update.sh b/pkgs/tools/admin/pulumi/update.sh
index fdadae6134ac..d52dbabb1387 100755
--- a/pkgs/tools/admin/pulumi/update.sh
+++ b/pkgs/tools/admin/pulumi/update.sh
@@ -3,6 +3,11 @@
 # shellcheck shell=bash
 # Bash 3 compatible for Darwin
 
+if [ -z "${GITHUB_TOKEN}" ]; then
+  echo >&2 "usage: GITHUB_TOKEN=… ./update.sh"
+  exit 1
+fi
+
 # Version of Pulumi from
 # https://www.pulumi.com/docs/get-started/install/versions/
 VERSION="3.21.0"
