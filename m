From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] stdenv: fixLibtool: escapeString search_path
Date: Wed, 07 Sep 2022 13:00:46 +0000
Message-ID: <190126.patch.4e020b304e36@nixpkgs.nixlore.dev>
In-Reply-To: <190126@nixpkgs.nixlore.dev>
References: <190126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190126/commits/4e020b304e36ed5c16feedf3f16f3ee0dc737423
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index ba82f8b91581..9de1a40c5b81 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1002,11 +1002,14 @@ fixLibtool() {
     for flag in "${flags[@]}"; do
         case "$flag" in
             -L*)
-                search_path+=" ${flag#-L}"
+                search_path+=" $(printf '%q' "${flag#-L}")"
                 ;;
         esac
     done
 
+    # TODO(@milahu): verify parsing of escaped strings:
+    # sys_lib_search_path='/a\ a/ /b\ b/'
+    # TODO(@milahu): escape backslashes for sed?
     sed -i "$1" \
         -e "s^eval \(sys_lib_search_path=\).*^\1'$search_path'^" \
         -e 's^eval sys_lib_.+search_path=.*^^'
