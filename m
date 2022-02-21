From: "Faye" <duxovni@duxovni.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux-rt: Fix incorrect sorting of kernel version numbers when determining latest version
Date: Mon, 21 Feb 2022 22:50:04 +0000
Message-ID: <161287.patch.a716a45b198d@nixpkgs.nixlore.dev>
In-Reply-To: <161287@nixpkgs.nixlore.dev>
References: <161287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161287/commits/a716a45b198d57f456a016acc418bc0e41cd7559
X-GitHub-Login: duxovni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When determining the latest linux-rt kernel version to update to, the list of filenames that `update-rt.sh` fetches from upstream is sorted lexicographically, while `update-rt.sh` assumes it's sorted in version order.  As a result, for example, 5.10.78 is considered newer than 5.10.100.  This change applies `sort --version-sort` to the extracted version numbers to properly identify the latest version.
---
 pkgs/os-specific/linux/kernel/update-rt.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/update-rt.sh b/pkgs/os-specific/linux/kernel/update-rt.sh
index ccb017933420..a9e0577fae92 100755
--- a/pkgs/os-specific/linux/kernel/update-rt.sh
+++ b/pkgs/os-specific/linux/kernel/update-rt.sh
@@ -38,6 +38,7 @@ latest-rt-version() {
     curl -sL "$mirror/projects/rt/$branch/sha256sums.asc" |
         sed -ne '/.patch.xz/ { s/.*patch-\(.*\).patch.xz/\1/p}' |
         grep -v '\-rc' |
+        sort --version-sort |
         tail -n 1
 }
 
