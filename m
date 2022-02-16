From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/manual: release notes for MySQL hardening changes
Date: Wed, 16 Feb 2022 10:36:34 +0000
Message-ID: <160310.patch.9a52d03df438@nixpkgs.nixlore.dev>
In-Reply-To: <160310@nixpkgs.nixlore.dev>
References: <160310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160310/commits/9a52d03df438a6c5b615f7c2a62cbef5d6618994
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2205.section.xml | 27 +++++++++++++++++++
 .../manual/release-notes/rl-2205.section.md   | 18 +++++++++++++
 2 files changed, 45 insertions(+)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index 12e32f27c3c0..df655e001cdd 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -243,6 +243,33 @@
   <section xml:id="sec-release-22.05-incompatibilities">
     <title>Backward Incompatibilities</title>
     <itemizedlist>
+      <listitem>
+        <para>
+          MySQL now listens only on loopback interface by default. This
+          change increases security, but may impact users who have MySQL
+          servers on separate machines or in containers. To get old
+          behaviour, set
+          <literal>services.mysql.settings.mysqld.bind-address = &quot;*&quot;</literal>.
+        </para>
+        <para>
+          MySQL module now also removes <literal>test</literal> database
+          and anonymous users by default on initial database setup. This
+          change doesn’t impact existing databases. To disable this
+          behaviour, refer to
+          <literal>services.mysql.dropInitialTestDatabase</literal> and
+          <literal>services.mysql.dropInitialAnonymousUsers</literal>
+          options.
+        </para>
+        <para>
+          To secure an existing database, run these commands:
+        </para>
+        <programlisting language="SQL">
+  DROP DATABASE test;
+  DELETE FROM mysql.db WHERE Db='test' OR Db='test\\_%';
+  DELETE FROM mysql.user WHERE User='';
+  FLUSH PRIVILEGES;
+</programlisting>
+      </listitem>
       <listitem>
         <para>
           <literal>pkgs.ghc</literal> now refers to
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 0acaa1ee2360..1989555648a6 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -75,6 +75,24 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 ## Backward Incompatibilities {#sec-release-22.05-incompatibilities}
 
+- MySQL now listens only on loopback interface by default. This change
+  increases security, but may impact users who have MySQL servers on
+  separate machines or in containers. To get old behaviour, set
+  `services.mysql.settings.mysqld.bind-address = "*"`.
+
+  MySQL module now also removes `test` database and anonymous users by default
+  on initial database setup. This change doesn't impact existing databases.
+  To disable this behaviour, refer to `services.mysql.dropInitialTestDatabase`
+  and `services.mysql.dropInitialAnonymousUsers` options.
+
+  To secure an existing database, run these commands:
+  ```SQL
+    DROP DATABASE test;
+    DELETE FROM mysql.db WHERE Db='test' OR Db='test\\_%';
+    DELETE FROM mysql.user WHERE User='';
+    FLUSH PRIVILEGES;
+  ```
+
 - `pkgs.ghc` now refers to `pkgs.targetPackages.haskellPackages.ghc`.
   This _only_ makes a difference if you are cross-compiling and will
   ensure that `pkgs.ghc` always runs on the host platform and compiles
