From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python.pkgs.pythonNamespacesHook: check parent directory exists before removing child
Date: Tue, 30 Nov 2021 17:15:21 +0000
Message-ID: <148038.patch.334c4a86e71d@nixpkgs.nixlore.dev>
In-Reply-To: <148038@nixpkgs.nixlore.dev>
References: <148038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148038/commits/334c4a86e71d99da274ef3b57103b6ef7f0f8f4a
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/python-namespaces-hook.sh    | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/hooks/python-namespaces-hook.sh b/pkgs/development/interpreters/python/hooks/python-namespaces-hook.sh
index 12ae50a19812..37479d9d4111 100644
--- a/pkgs/development/interpreters/python/hooks/python-namespaces-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/python-namespaces-hook.sh
@@ -25,7 +25,12 @@ pythonNamespacesHook() {
             fi
 
             # remove ${pname}-${version}-${python-interpeter}-nspkg.pth
-            if [ -z ${dontRemovePth-} ]; then
+            #
+            # Still need to check that parent directory exists in the
+            # event of a "meta-package" package, which will just install
+            # other packages, but not produce anything in site-packages
+            # besides meta information
+            if [ -d "${constructedPath}/../" -a -z ${dontRemovePth-} ]; then
                 # .pth files are located in the parent directory of a module
                 @findutils@/bin/find ${constructedPath}/../ -name '*-nspkg.pth' -exec rm -v "{}" +
             fi
