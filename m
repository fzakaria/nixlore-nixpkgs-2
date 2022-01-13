From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] fix: off by one error in progress reporting
Date: Thu, 13 Jan 2022 12:18:59 +0000
Message-ID: <154880.patch.b0e8fc06ca61@nixpkgs.nixlore.dev>
In-Reply-To: <154880@nixpkgs.nixlore.dev>
References: <154880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154880/commits/b0e8fc06ca61865188fa0dc1cfe7ad76bec7db2c
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/pulumi/update.sh b/pkgs/tools/admin/pulumi/update.sh
index d52dbabb1387..b489e582a919 100755
--- a/pkgs/tools/admin/pulumi/update.sh
+++ b/pkgs/tools/admin/pulumi/update.sh
@@ -47,7 +47,7 @@ pulumi_repos=(
 
 # Dynamically builds the plugin array, using the API for getting the
 # latest version.
-plugin_num=0
+plugin_num=1
 plugins=()
 for key in "${pulumi_repos[@]}"; do
   plugin="${key}=$(gh api "repos/pulumi/pulumi-${key}/releases/latest" --jq '.tag_name | sub("^v"; "")')"
