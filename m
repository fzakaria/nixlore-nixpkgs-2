From: "nviets" <nathan.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] updated node patch
Date: Mon, 24 Jul 2023 23:51:11 +0000
Message-ID: <245269.patch.3a0d056a5a00@nixpkgs.nixlore.dev>
In-Reply-To: <245269@nixpkgs.nixlore.dev>
References: <245269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245269/commits/3a0d056a5a003a1f4454863637defc36775d1b0c
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/rstudio/use-system-node.patch     | 34 +++++--------------
 1 file changed, 8 insertions(+), 26 deletions(-)

diff --git a/pkgs/applications/editors/rstudio/use-system-node.patch b/pkgs/applications/editors/rstudio/use-system-node.patch
index 248f4fe86e21..a3bd6f18fb4b 100644
--- a/pkgs/applications/editors/rstudio/use-system-node.patch
+++ b/pkgs/applications/editors/rstudio/use-system-node.patch
@@ -1,29 +1,11 @@
 --- a/src/gwt/build.xml
 +++ b/src/gwt/build.xml
-@@ -83,24 +83,7 @@
-       <echo>Concatenated acesupport files to 'acesupport.js'</echo>
-    </target>
- 
--   <!-- panmirror typescript library -->
--   <!-- ensure version matches RSTUDIO_NODE_VERSION -->
--   <property name="node.version" value="16.14.0"/>
+@@ -86,7 +86,7 @@
+    <!-- panmirror typescript library -->
+    <!-- ensure version matches RSTUDIO_NODE_VERSION -->
+    <property name="node.version" value="16.14.0"/>
 -   <property name="node.dir" value="../../dependencies/common/node/${node.version}"/>
--   <condition property="node.bin" value="../../../${node.dir}/bin/node">
--     <not>
--        <os family="windows" />
--     </not>
--   </condition>
--   <condition property="node.bin" value="${node.dir}/node.exe">
--     <os family="windows" />
--   </condition>
--
--   <!-- use node from /opt/rstudio-tools if installed (typical for Docker) -->
--   <available
--      property="node.bin"
--      value="/opt/rstudio-tools/dependencies/common/node/${node.version}/bin/node"
--      file="/opt/rstudio-tools/dependencies/common/node/${node.version}/bin/node"/>
-+    <property name="node.bin" value="@node@/bin/node"/>
- 
-    <property name="panmirror.dir" value="./panmirror/src/editor"/>
-    <property name="panmirror.build.dir" value="./www/js/panmirror"/>
-
++   <property name="node.bin" value="@node@/bin/node"/>
+    <!-- use yarn from system but will prefer yarn from dependencies if available -->
+    <condition property="yarn.bin" value="yarn">
+      <not>
