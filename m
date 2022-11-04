From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-daemon: default nix.settings.max-jobs to 1
Date: Fri, 04 Nov 2022 09:43:59 +0000
Message-ID: <199491.patch.fe44ceaca8a5@nixpkgs.nixlore.dev>
In-Reply-To: <199491@nixpkgs.nixlore.dev>
References: <199491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199491/commits/fe44ceaca8a509daea63e1dccd486e2d97b39f19
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2211.section.xml    | 16 ++++++++++++++++
 .../doc/manual/release-notes/rl-2211.section.md  |  6 ++++++
 nixos/modules/services/misc/nix-daemon.nix       |  5 ++---
 3 files changed, 24 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index 061eb1a309b4..0d825853fe38 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -806,6 +806,22 @@
           for <literal>termonad</literal> has been removed.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          The NixOS option <literal>nix.settings.max-jobs</literal> has
+          been changed from auto to 1. This default is the same as
+          documented in manpage for nix.conf.
+        </para>
+      </listitem>
+      <listitem>
+        <para>
+          The build environments do not set the maximum system load for
+          make and ninja (see (treewide: drop
+          -l$NIX_BUILD_CORES)[https://github.com/NixOS/nixpkgs/pull/192447]).
+          Please check Nix configurations <literal>max-jobs</literal>
+          and <literal>cores</literal> to prevent high system loads.
+        </para>
+      </listitem>
       <listitem>
         <para>
           (Neo)Vim can not be configured with
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index 903327c6e8e2..28e38d302333 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -253,6 +253,12 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
 
 - The top-level `termonad-with-packages` alias for `termonad` has been removed.
 
+- The NixOS option `nix.settings.max-jobs` has been changed from auto to 1.
+  This default is the same as documented in manpage for nix.conf.
+
+- The build environments do not set the maximum system load for make and ninja (see (treewide: drop -l$NIX_BUILD_CORES)[https://github.com/NixOS/nixpkgs/pull/192447]).
+  Please check Nix configurations `max-jobs` and `cores` to prevent high system loads.
+
 - (Neo)Vim can not be configured with `configure.pathogen` anymore to reduce maintainance burden.
   Use `configure.packages` instead.
 - Neovim can not be configured with plug anymore (still works for vim).
diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index e8a21c352bdd..6015abfdff73 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -484,12 +484,11 @@ in
           options = {
             max-jobs = mkOption {
               type = types.either types.int (types.enum [ "auto" ]);
-              default = "auto";
+              default = 1;
               example = 64;
               description = lib.mdDoc ''
                 This option defines the maximum number of jobs that Nix will try to
-                build in parallel. The default is auto, which means it will use all
-                available logical cores. It is recommend to set it to the total
+                build in parallel. The special value auto causes Nix to use the
                 number of logical cores in your system (e.g., 16 for two CPUs with 4
                 cores each and hyper-threading).
               '';
