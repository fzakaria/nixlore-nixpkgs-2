From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/42] nixos/doc/rl-2205: Add note about pkgs.fetchFromGitHub changes
Date: Mon, 03 Jan 2022 20:16:57 +0000
Message-ID: <153386.patch.40d026dc18d1@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386/commits/40d026dc18d18498cb246e6a3e0342eda3955ba1
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2205.section.xml    | 16 ++++++++++++++++
 .../doc/manual/release-notes/rl-2205.section.md  |  9 +++++++++
 2 files changed, 25 insertions(+)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index 0f0509b4e609..6004b840f0c3 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -229,6 +229,22 @@
           new versions will release.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <literal>pkgs.fetchFromGitHub</literal> will now default to
+          using the repo and rev to create a default name for the
+          derivation. This helps to avoid the cases in which an
+          unchanged sha256 doesn’t expose the misaligned behavior.
+          However, this also means that usage of <quote>source/</quote>
+          as the derivation’s sourceRoot may be broken. This can be
+          mitigated by using <literal>${src.name}</literal> instead of
+          <quote>source</quote>. For usage such as
+          <literal>sourceRoot = &quot;source/sub_dir&quot;;</literal>
+          may be replaced with
+          <literal>prePatch = &quot;cd sub_dir&quot;;</literal> in most
+          cases.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <literal>services.kubernetes.addons.dashboard</literal> was
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 748837d1d9a0..3be6c1ec9bd8 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -79,6 +79,15 @@ In addition to numerous new and upgraded packages, this release has the followin
   org-contrib, refer to the ones in `pkgs.emacsPackages.elpaPackages` and
   `pkgs.emacsPackages.nongnuPackages` where the new versions will release.
 
+- `pkgs.fetchFromGitHub` will now default to using the repo and rev
+  to create a default name for the derivation. This helps to avoid
+  the cases in which an unchanged sha256 doesn't expose the misaligned
+  behavior. However, this also means that usage of "source/" as the
+  derivation's sourceRoot may be broken. This can be mitigated by
+  using `${src.name}` instead of "source". For usage such as
+  `sourceRoot = "source/sub_dir";` may be replaced with
+  `prePatch = "cd sub_dir";` in most cases.
+
 - `services.kubernetes.addons.dashboard` was removed due to it being an outdated version.
 
 - The DHCP server (`services.dhcpd4`, `services.dhcpd6`) has been hardened.
