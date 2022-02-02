From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] nixos/rl-2205: add release notes about steam and lutris improvements
Date: Wed, 02 Feb 2022 22:26:20 +0000
Message-ID: <157907.patch.cde42ec673e6@nixpkgs.nixlore.dev>
In-Reply-To: <157907@nixpkgs.nixlore.dev>
References: <157907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157907/commits/cde42ec673e60474fdc1e638dd6976bfaeb14fd2
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2205.section.xml     | 15 +++++++++++++++
 nixos/doc/manual/release-notes/rl-2205.section.md |  4 ++++
 2 files changed, 19 insertions(+)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index cf5dd6c09163..ab775fb7620e 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -60,6 +60,13 @@
           upgrade notes</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <literal>steam</literal> and <literal>lutris</literal> support
+          for nvidia cards has been improved, proton runtimes 5-7 now
+          work as expected.
+        </para>
+      </listitem>
       <listitem>
         <para>
           systemd services can now set
@@ -1811,6 +1818,14 @@
           rebuilt.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <literal>services.xserver.videoDrivers = [ &quot;nvidia&quot; ];</literal>
+          will now also install
+          <literal>pkgs.nvidia-vaapi-driver</literal> as a driver as
+          well.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <literal>security.acme</literal> certificates will now
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 675a53996efd..0380bbd35bee 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -23,6 +23,8 @@ In addition to numerous new and upgraded packages, this release has the followin
   Migrations may take a while, see the [changelog](https://docs.mattermost.com/install/self-managed-changelog.html#release-v6-3-extended-support-release)
   and [important upgrade notes](https://docs.mattermost.com/upgrade/important-upgrade-notes.html).
 
+- `steam` and `lutris` support for nvidia cards has been improved, proton runtimes 5-7 now work as expected.
+
 - systemd services can now set [systemd.services.\<name\>.reloadTriggers](#opt-systemd.services) instead of `reloadIfChanged` for a more granular distinction between reloads and restarts.
 
 - Systemd has been upgraded to the version 250.
@@ -673,6 +675,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 - The `services.unifi-video.openPorts` option default value of `true` is now deprecated and will be changed to `false` in 22.11.
   Configurations using this default will print a warning when rebuilt.
 
+- `services.xserver.videoDrivers = [ "nvidia" ];` will now also install `pkgs.nvidia-vaapi-driver` as a driver as well.
+
 - `security.acme` certificates will now correctly check for CA
   revokation before reaching their minimum age.
 
