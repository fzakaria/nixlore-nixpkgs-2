From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cygwin-dll-link: use getAllOutputNames in _linkDeps
Date: Sun, 13 Dec 2026 05:42:35 +0000
Message-ID: <601704.patch.36c5246c2b51@nixpkgs.nixlore.dev>
In-Reply-To: <601704@nixpkgs.nixlore.dev>
References: <601704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601704/commits/36c5246c2b516643ffcacd297d24d3235989daf1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh b/pkgs/os-specific/cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh
index 95e63b5458ab..d0d00fb29547 100644
--- a/pkgs/os-specific/cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh
+++ b/pkgs/os-specific/cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh
@@ -43,7 +43,7 @@ _linkDeps() {
   fi
 
   local output inOutput
-  for output in $outputs ; do
+  for output in $(getAllOutputNames); do
     if [[ $target == "${!output}"* && ! -L $target ]]; then
       echo "_linkDeps: $target is in $output (${!output})." 1>&2
       inOutput=1
