From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] add missing ids
Date: Wed, 20 Oct 2021 02:06:26 +0000
Message-ID: <142282.patch.f871c0428256@nixpkgs.nixlore.dev>
In-Reply-To: <142282@nixpkgs.nixlore.dev>
References: <142282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142282/commits/f871c04282568baed0a6709003f001791f58f7d3
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/systemd-environment-and-secrets.section.md  | 4 ++--
 .../manual/development/systemd-state-management.section.md  | 4 ++--
 .../development/systemd-environment-and-secrets.section.xml | 4 ++--
 .../development/systemd-state-management.section.xml        | 6 +++---
 4 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/nixos/doc/manual/development/systemd-environment-and-secrets.section.md b/nixos/doc/manual/development/systemd-environment-and-secrets.section.md
index c63395977ffe..42f68679e611 100644
--- a/nixos/doc/manual/development/systemd-environment-and-secrets.section.md
+++ b/nixos/doc/manual/development/systemd-environment-and-secrets.section.md
@@ -1,4 +1,4 @@
-## Environment and secret maangement {#sec-systemd-environment-and-secrets}
+## Environment and secret maangement {#sec-systemd-environment}
 
 The `environment` attribute is used to pass environment variables to the systemd service.
 ```
@@ -13,7 +13,7 @@ Environment variables should not contain secret data.
 The main reason being that environment variables are accessible to unpriviledged users.
 See [systemd doc](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#Environment=) for a more detailed explanation.
 
-### Secret management
+### Secret management {#sec-systemd-secrets}
 
 To pass secret data to a systemd service, systemd has the `LoadCredential` mechanism.
 By passing a file path to systemd, it will make sure that the file is available to the process under a specific path.
diff --git a/nixos/doc/manual/development/systemd-state-management.section.md b/nixos/doc/manual/development/systemd-state-management.section.md
index c3c1e285aa58..b254e53a73e7 100644
--- a/nixos/doc/manual/development/systemd-state-management.section.md
+++ b/nixos/doc/manual/development/systemd-state-management.section.md
@@ -5,7 +5,7 @@ A special section is dedicated at the end regarding databases.
 
 TODO: section on RuntimeDir, StateDir, WorkingDir
 
-### Database management
+### Database connection {#sec-systemd-state-management-database-connection}
 
 Most databases have 2 modes of connection, over TCP or over Unix socket. Connecting over a unix socket can provide 2 advantages
 - 30% performance improvement as packets don't need to be encoder over TCP
@@ -14,7 +14,7 @@ Most databases have 2 modes of connection, over TCP or over Unix socket. Connect
 Therefore the default for database connection for services is recommended to be with a unix socket. For postgres for example, the `host` needs to start with a `/`.
 [nixpkgs-example](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/lemmy.nix#L98)
 
-### Database initialisation
+### Database initialisation {#sec-systemd-state-management-database-initialisation}
 
 To initialise a database that a service depends on, it's customary to create another systemd service that will be `partOf` your main service.
 The initialisation service should be run by the database superuser so as not to require sudo.
diff --git a/nixos/doc/manual/from_md/development/systemd-environment-and-secrets.section.xml b/nixos/doc/manual/from_md/development/systemd-environment-and-secrets.section.xml
index 776d053edd3c..69f7be3c3c50 100644
--- a/nixos/doc/manual/from_md/development/systemd-environment-and-secrets.section.xml
+++ b/nixos/doc/manual/from_md/development/systemd-environment-and-secrets.section.xml
@@ -1,4 +1,4 @@
-<section xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xml:id="sec-systemd-environment-and-secrets">
+<section xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xml:id="sec-systemd-environment">
   <title>Environment and secret maangement</title>
   <para>
     The <literal>environment</literal> attribute is used to pass
@@ -22,7 +22,7 @@ environment = {
     <link xlink:href="https://www.freedesktop.org/software/systemd/man/systemd.exec.html#Environment=">systemd
     doc</link> for a more detailed explanation.
   </para>
-  <section>
+  <section xml:id="sec-systemd-secrets">
     <title>Secret management</title>
     <para>
       To pass secret data to a systemd service, systemd has the
diff --git a/nixos/doc/manual/from_md/development/systemd-state-management.section.xml b/nixos/doc/manual/from_md/development/systemd-state-management.section.xml
index 311cce6553c1..e3ffd69fa31d 100644
--- a/nixos/doc/manual/from_md/development/systemd-state-management.section.xml
+++ b/nixos/doc/manual/from_md/development/systemd-state-management.section.xml
@@ -8,8 +8,8 @@
   <para>
     TODO: section on RuntimeDir, StateDir, WorkingDir
   </para>
-  <section>
-    <title>Database management</title>
+  <section xml:id="sec-systemd-state-management-database-connection">
+    <title>Database connection</title>
     <para>
       Most databases have 2 modes of connection, over TCP or over Unix
       socket. Connecting over a unix socket can provide 2 advantages
@@ -37,7 +37,7 @@
       <link xlink:href="https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/lemmy.nix#L98">nixpkgs-example</link>
     </para>
   </section>
-  <section>
+  <section xml:id="sec-systemd-state-management-database-initialisation">
     <title>Database initialisation</title>
     <para>
       To initialise a database that a service depends on, it’s customary
