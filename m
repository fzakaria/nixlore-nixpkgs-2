From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] nixos/manual: add networkd default to release notes
Date: Wed, 23 Nov 2022 09:37:09 +0000
Message-ID: <202488.patch.41976de69293@nixpkgs.nixlore.dev>
In-Reply-To: <202488@nixpkgs.nixlore.dev>
References: <202488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202488/commits/41976de69293e8cac5c219f0599f9b3db34b510d
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/from_md/release-notes/rl-2305.section.xml | 12 +++++++++++-
 nixos/doc/manual/release-notes/rl-2305.section.md    |  2 +-
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
index 51dafd38c1ac..849aa8847cf6 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
@@ -13,7 +13,17 @@
     <itemizedlist spacing="compact">
       <listitem>
         <para>
-          Create the first release note entry in this section!
+          NixOS now uses
+          <link linkend="opt-systemd.network">systemd-networkd</link> as
+          its default networking backend. With networkd, many network
+          configurations which previously required use of
+          <xref linkend="opt-networking.localCommands" /> can be
+          expressed declaratively. Networkd’s connection management is
+          also significantly more reliable than the scripted networking
+          implementation previously in use by default. If you wish to
+          continue using scripted networking, set
+          <xref linkend="opt-networking.useNetworkd" /> to
+          <literal>false</literal>.
         </para>
       </listitem>
     </itemizedlist>
diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index 5bc6c8614895..795b382294c6 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -8,7 +8,7 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- NixOS now uses [systemd-networkd](#opt-systemd.network) as its default networking backend. With networkd, many network configurations which previously required use of [](#opt-networking.localCommands) can be expressed declaratively. Networkd's connection management is also significantly more reliable than the scripted networking implementation previously in use by default. If you wish to continue using scripted networking, set [](#opt-networking.useNetworkd) to `false`.
 
 ## New Services {#sec-release-23.05-new-services}
 
