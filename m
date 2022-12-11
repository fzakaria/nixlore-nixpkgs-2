From: "KFears" <kfearsoff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/doc: add notes for ext plugins in CoreDNS
Date: Sun, 11 Dec 2022 16:49:09 +0000
Message-ID: <205649.patch.3aed2744a020@nixpkgs.nixlore.dev>
In-Reply-To: <205649@nixpkgs.nixlore.dev>
References: <205649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205649/commits/3aed2744a0201eeb800a6d513e56147b3f3d2483
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2305.section.xml | 30 +++++++++++++++++++
 .../manual/release-notes/rl-2305.section.md   | 13 ++++++++
 2 files changed, 43 insertions(+)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
index de8a830b0209..d88911ed4d8b 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
@@ -195,6 +195,36 @@
           deprecated when NixOS 22.11 reaches end of life.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          CoreDNS can now be built with external plugins by overriding
+          <literal>externalPlugins</literal> and
+          <literal>vendorSha256</literal> arguments like this:
+        </para>
+      </listitem>
+    </itemizedlist>
+    <programlisting>
+services.coredns = {
+  enable = true;
+  package = pkgs.coredns.override {
+    externalPlugins = [&quot;fanout&quot;];
+    vendorSha256 = &quot;&lt;sha256 hash&gt;&quot;;
+  };
+};
+</programlisting>
+    <para>
+      To get the necessary sha256 hash, set
+      <literal>vendorSha256 = lib.fakeHash;</literal>. The build will
+      fail and produce your sha256 hash in the error message. You should
+      copy that hash and use it for your
+      <literal>vendorSha256</literal>. Please note! If you use this
+      feature, you will not receive updates to CoreDNS when you upgrade
+      your system. To update CoreDNS, you’ll have to update
+      <literal>vendorSha256</literal>; for that, set
+      <literal>vendorSha256 = lib.fakeHash;</literal> again and follow
+      the steps above.
+    </para>
+    <itemizedlist>
       <listitem>
         <para>
           To reduce closure size in
diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index 049a620eb455..97e86a2a3a72 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -60,6 +60,19 @@ In addition to numerous new and upgraded packages, this release has the followin
   `services.dnsmasq.extraConfig` will be deprecated when NixOS 22.11 reaches
   end of life.
 
+- CoreDNS can now be built with external plugins by overriding `externalPlugins` and `vendorSha256` arguments like this:
+```
+services.coredns = {
+  enable = true;
+  package = pkgs.coredns.override {
+    externalPlugins = ["fanout"];
+    vendorSha256 = "<sha256 hash>";
+  };
+};
+```
+To get the necessary sha256 hash, set `vendorSha256 = lib.fakeHash;`. The build will fail and produce your sha256 hash in the error message. You should copy that hash and use it for your `vendorSha256`.
+Please note! If you use this feature, you will not receive updates to CoreDNS when you upgrade your system. To update CoreDNS, you'll have to update `vendorSha256`; for that, set `vendorSha256 = lib.fakeHash;` again and follow the steps above.
+
 - To reduce closure size in `nixos/modules/profiles/minimal.nix` profile disabled installation documentations and manuals. Also disabled `logrotate` and `udisks2` services.
 
 - The minimal ISO image now use `nixos/modules/profiles/minimal.nix` profile.
