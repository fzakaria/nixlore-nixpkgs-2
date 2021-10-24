From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/rl-2111: mention setting user shell implies program.<shell>.enable
Date: Sun, 24 Oct 2021 12:02:38 +0000
Message-ID: <142737.patch.10768721de9b@nixpkgs.nixlore.dev>
In-Reply-To: <142737@nixpkgs.nixlore.dev>
References: <142737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142737/commits/10768721de9b67e49ce3e2a676613d146c2c4e03
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../doc/manual/from_md/release-notes/rl-2111.section.xml  | 8 ++++++++
 nixos/doc/manual/release-notes/rl-2111.section.md         | 1 +
 2 files changed, 9 insertions(+)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
index d60a100a2f22..1ab79d93f411 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
@@ -518,6 +518,14 @@ Superuser created successfully.
 }
 </programlisting>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="options.html#opt-users.users._name_.shell">users.users.&lt;name&gt;.shell</link>
+          now implies the corresponding enable option of the shell, if
+          one exists. If this is undesired, you can override it by
+          manually setting the option to false.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <literal>services.geoip-updater</literal> was broken and has
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index a8ca755d611f..3daef7a490d3 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -193,6 +193,7 @@ In addition to numerous new and upgraded packages, this release has the followin
     users.groups.foo = {};
   }
   ```
+- [users.users.&lt;name&gt;.shell](options.html#opt-users.users._name_.shell) now implies the corresponding enable option of the shell, if one exists. If this is undesired, you can override it by manually setting the option to false.
 
 - `services.geoip-updater` was broken and has been replaced by [services.geoipupdate](options.html#opt-services.geoipupdate.enable).
 
