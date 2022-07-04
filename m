From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/57] nixos/doc/writing-nixos-test: Improve section about matrix module
Date: Mon, 04 Jul 2022 02:13:31 +0000
Message-ID: <180071.patch.b60ee671921f@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/b60ee671921f2392e3a7058850bfb09587457394
X-GitHub-Login: andrew-hoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/development/writing-nixos-tests.section.md  |  8 ++++----
 .../development/writing-nixos-tests.section.xml        | 10 +++++-----
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index e8f39d2a6605..8b9d810251af 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -530,17 +530,17 @@ It has picked up on the `matrix` and only returns the derivations constructed fo
 
 The test related options such as `nodes` at the root of the test configuration still exist there, but are not demanded by `runTest`, so only their copies at each of the choices are evaluated. Hence, the "root" can see the consequences of the choices.
 
-However, some variations aren't simply parametric, but require specific configuration for some choices.
-This can be added in the `module` option:
+Some variations aren't simply parametric, but require specific configuration for some choices.
+These can be added in the `module` submodule:
 
 ```nix
 { lib, setup, ... }: {
-  matrix.backend.choice.smtp.module = { ... }: {
+  matrix.backend.choice.smtp.module = { lib, setup, ... }: {
     defaults.services.foo.backend = "smtp";
     nodes.smtpserver = { … };
     _module.args.setup = "";
   };
-  matrix.backend.choice.rest.module = { ... }: {
+  matrix.backend.choice.rest.module = { lib, setup, ... }: {
     _module.args.setup = ''
       # extra setup for the rest backend
     '';
diff --git a/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml b/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
index a22d716cdfc7..bf3f77bfe347 100644
--- a/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
+++ b/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
@@ -838,18 +838,18 @@ def foo_running():
       can see the consequences of the choices.
     </para>
     <para>
-      However, some variations aren’t simply parametric, but require
-      specific configuration for some choices. This can be added in the
-      <literal>module</literal> option:
+      Some variations aren’t simply parametric, but require specific
+      configuration for some choices. These can be added in the
+      <literal>module</literal> submodule:
     </para>
     <programlisting language="bash">
 { lib, setup, ... }: {
-  matrix.backend.choice.smtp.module = { ... }: {
+  matrix.backend.choice.smtp.module = { lib, setup, ... }: {
     defaults.services.foo.backend = &quot;smtp&quot;;
     nodes.smtpserver = { … };
     _module.args.setup = &quot;&quot;;
   };
-  matrix.backend.choice.rest.module = { ... }: {
+  matrix.backend.choice.rest.module = { lib, setup, ... }: {
     _module.args.setup = ''
       # extra setup for the rest backend
     '';
