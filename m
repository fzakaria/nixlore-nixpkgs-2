From: "citriqa" <git-noreply@citri.qa>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] makeModulesClosure: expose extra file to depmod to silence warning
Date: Thu, 01 Jun 2023 18:25:03 +0000
Message-ID: <235431.patch.e9ca755b141b@nixpkgs.nixlore.dev>
In-Reply-To: <235431@nixpkgs.nixlore.dev>
References: <235431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235431/commits/e9ca755b141b643397b575c3c2ca9ac30976f697
X-GitHub-Login: citriqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

depmod wants this file since
kmod-project/kmod@0246e06340df292b5dda4bc00e24cc9ae894e881,
released with v30
---
 pkgs/build-support/kernel/modules-closure.sh | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
index b9ce4bcbe71c..8befc78e194b 100644
--- a/pkgs/build-support/kernel/modules-closure.sh
+++ b/pkgs/build-support/kernel/modules-closure.sh
@@ -80,12 +80,10 @@ for module in $(cat closure); do
     done
 done
 
-# copy module ordering hints for depmod
-cp $kernel/lib/modules/"$version"/modules.order $out/lib/modules/"$version"/.
-cp $kernel/lib/modules/"$version"/modules.builtin $out/lib/modules/"$version"/.
+# copy module hints for depmod
+cp $kernel/lib/modules/"$version"/modules.{order,builtin{,.modinfo}} -t $out/lib/modules/"$version"
 
 depmod -b $out -a $version
 
 # remove original hints from final derivation
-rm $out/lib/modules/"$version"/modules.order
-rm $out/lib/modules/"$version"/modules.builtin
+rm $out/lib/modules/"$version"/modules.{order,builtin{,.modinfo}}
