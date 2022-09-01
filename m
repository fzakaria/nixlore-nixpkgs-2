From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] config: add allowInsecurePackages that defaults to true
Date: Thu, 01 Sep 2022 12:13:04 +0000
Message-ID: <189261.patch.8ec3e9d5144e@nixpkgs.nixlore.dev>
In-Reply-To: <189261@nixpkgs.nixlore.dev>
References: <189261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189261/commits/8ec3e9d5144ef478931677b76876b9dcf04221fe
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now setting meta.knownVurnabilities breaks evaluation in the
default configuration for a packages. This makes it impossible to
maintain that metadata adequately.
---
 doc/using/configuration.chapter.md                   | 12 +++++++++++-
 .../manual/from_md/release-notes/rl-2211.section.xml | 10 ++++++++++
 nixos/doc/manual/release-notes/rl-2211.section.md    |  4 ++++
 pkgs/stdenv/generic/check-meta.nix                   |  1 +
 pkgs/top-level/config.nix                            |  8 ++++++++
 5 files changed, 34 insertions(+), 1 deletion(-)

diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
index 3c46dc3227a6..0fccab663dad 100644
--- a/doc/using/configuration.chapter.md
+++ b/doc/using/configuration.chapter.md
@@ -137,18 +137,27 @@ A complete list of licenses can be found in the file `lib/licenses.nix` of the n
 
 There are several ways to tweak how Nix handles a package which has been marked as insecure.
 
+-   By default insecure packages are allowed, to disable them you may add `allowInsecurePackages = false;` to your user's configuration file, like this:
+
+    ```nix
+    {
+      allowInsecurePackages = true;
+    }
+    ```
+
 -   To temporarily allow all insecure packages, you can use an environment variable for a single invocation of the nix tools:
 
     ```ShellSession
     $ export NIXPKGS_ALLOW_INSECURE=1
     ```
 
--   It is possible to permanently allow individual insecure packages, while still blocking other insecure packages by default using the `permittedInsecurePackages` configuration option in the user configuration file.
+-   It is possible to permanently allow individual insecure packages, while still blocking other insecure packages by default using the `permittedInsecurePackages` and setting ``allowInsecurePackages = false;`` configuration option in the user configuration file.
 
     The following example configuration permits the installation of the hypothetically insecure package `hello`, version `1.2.3`:
 
     ```nix
     {
+      allowInsecurePackages = false;
       permittedInsecurePackages = [
         "hello-1.2.3"
       ];
@@ -163,6 +172,7 @@ There are several ways to tweak how Nix handles a package which has been marked
 
     ```nix
     {
+      allowInsecurePackages = false;
       allowInsecurePredicate = pkg: builtins.stringLength (lib.getName pkg) <= 5;
     }
     ```
diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index e3c76918911a..045d7d8f3511 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -11,6 +11,16 @@
       has the following highlights:
     </para>
     <itemizedlist>
+      <listitem>
+        <para>
+          Insecure packages are now allowed by default to be able to
+          complete <literal>meta.knownVurnabilities</literal>. If you
+          want to disallow insecure packages again you can set
+          <literal>nixpkgs.config.allowInsecurePackages = false;</literal>
+          or add <literal>allowInsecurePackages = false;</literal> to
+          <literal>~/.config/nixpkgs/config.nix</literal>.
+        </para>
+      </listitem>
       <listitem>
         <para>
           During cross-compilation, tests are now executed if the test
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index afeaa7aaac73..3075f70d9e4b 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -6,6 +6,10 @@ Support is planned until the end of June 2023, handing over to 23.05.
 
 In addition to numerous new and upgraded packages, this release has the following highlights:
 
+- Insecure packages are now allowed by default to be able to complete `meta.knownVurnabilities`.
+  If you want to disallow insecure packages again you can set `nixpkgs.config.allowInsecurePackages = false;`
+  or add `allowInsecurePackages = false;` to `~/.config/nixpkgs/config.nix`.
+
 - During cross-compilation, tests are now executed if the test suite can be executed
   by the build platform. This is the case when doing “native” cross-compilation
   where the build and host platforms are largely the same, but the nixpkgs' cross
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index f9bea506af6e..b2ef3e79433a 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -87,6 +87,7 @@ let
   hasAllowedInsecure = attrs:
     !(isMarkedInsecure attrs) ||
     allowInsecurePredicate attrs ||
+    config.allowInsecurePackages ||
     builtins.getEnv "NIXPKGS_ALLOW_INSECURE" == "1";
 
 
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 0ab29d851636..0a00fd685df6 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -76,6 +76,14 @@ let
       '';
     };
 
+    allowInsecurePackages = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether to allow packages with known security issues and vurnabilties.
+      '';
+    };
+
     allowUnfree = mkOption {
       type = types.bool;
       default = false;
