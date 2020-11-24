From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: support --extra-substituters
Date: Tue, 24 Nov 2020 15:47:25 +0000
Message-ID: <104779.patch.23a63918a14f@nixpkgs.nixlore.dev>
In-Reply-To: <104779@nixpkgs.nixlore.dev>
References: <104779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104779/commits/23a63918a14f5345a12c0248af53460c8e8ec55e
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/man-nixos-rebuild.xml        | 19 +++++++++++++++++++
 .../modules/installer/tools/nixos-rebuild.sh  |  2 +-
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/man-nixos-rebuild.xml b/nixos/doc/manual/man-nixos-rebuild.xml
index d0ff81c1dbb3..7a83fa986788 100644
--- a/nixos/doc/manual/man-nixos-rebuild.xml
+++ b/nixos/doc/manual/man-nixos-rebuild.xml
@@ -85,6 +85,10 @@
     <option>--builders</option> <replaceable>builder-spec</replaceable>
    </arg>
 
+   <arg>
+    <option>--extra-substituters</option> <replaceable>substituter-spec</replaceable>
+   </arg>
+
    <sbr/>
 
    <arg>
@@ -445,6 +449,21 @@
     </listitem>
    </varlistentry>
 
+   <varlistentry>
+    <term>
+     <option>--extra-substituters</option> <replaceable>substituter-spec</replaceable>
+    </term>
+    <listitem>
+     <para>
+      Allow ad-hoc addition of binary cache substituters for building the new
+      system. This requires the user executing <command>nixos-rebuild</command>
+      (usually root) to be configured as a trusted user in the Nix daemon.
+      This can be achieved by using the <literal>nix.trustedUsers</literal> NixOS
+      option.
+     </para>
+    </listitem>
+   </varlistentry>
+
    <varlistentry>
     <term>
      <option>--profile-name</option>
diff --git a/nixos/modules/installer/tools/nixos-rebuild.sh b/nixos/modules/installer/tools/nixos-rebuild.sh
index e452e24d263d..6c5c337e4871 100644
--- a/nixos/modules/installer/tools/nixos-rebuild.sh
+++ b/nixos/modules/installer/tools/nixos-rebuild.sh
@@ -64,7 +64,7 @@ while [ "$#" -gt 0 ]; do
         repair=1
         extraBuildFlags+=("$i")
         ;;
-      --max-jobs|-j|--cores|-I|--builders)
+      --max-jobs|-j|--cores|-I|--builders|--extra-substituters)
         j="$1"; shift 1
         extraBuildFlags+=("$i" "$j")
         ;;
