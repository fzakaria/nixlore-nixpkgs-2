From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release-notes 22.11: improve i18n notes
Date: Sat, 07 Jan 2023 17:03:59 +0000
Message-ID: <209514.patch.815f80230947@nixpkgs.nixlore.dev>
In-Reply-To: <209514@nixpkgs.nixlore.dev>
References: <209514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209514/commits/815f80230947edda48427e5098b1a5a884ec4256
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2211.section.xml | 22 ++++++++++++++-----
 .../manual/release-notes/rl-2211.section.md   |  7 +++---
 2 files changed, 20 insertions(+), 9 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index 2d7226caa5b5..65b488ec05f1 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -334,20 +334,30 @@
       </listitem>
       <listitem>
         <para>
-          <literal>i18n.supportedLocales</literal> is now only generated
-          with the locales set in <literal>i18n.defaultLocale</literal>
-          and <literal>i18n.extraLocaleSettings</literal>.
+          locales generated through
+          <literal>i18n.supportedLocales</literal> now only contain the
+          locales set in <literal>i18n.defaultLocale</literal> and
+          <literal>i18n.extraLocaleSettings</literal>.
         </para>
         <itemizedlist spacing="compact">
           <listitem>
             <para>
-              This reduces the final system closure size by up to 200MB.
+              Previously by default all locales where generated which
+              used about 200MB.
             </para>
           </listitem>
           <listitem>
             <para>
-              If you require all locales installed, set the option to
-              <literal>[ &quot;all&quot; ]</literal>.
+              If you set a different locale in your desktop environment
+              or <literal>LC_*</literal> variables then defined in the
+              above listed options, you need to adjust your config to
+              avoid breakages.
+            </para>
+          </listitem>
+          <listitem>
+            <para>
+              If you require all locales installed, set
+              <literal>i18n.supportedLocales = [ &quot;all&quot; ]</literal>.
             </para>
           </listitem>
         </itemizedlist>
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index e92c776b33e3..9d60ce08f2ee 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -98,9 +98,10 @@ In addition to numerous new and upgraded packages, this release includes the fol
   and [changelog](https://ngrok.com/docs/ngrok-agent/changelog). Notably, breaking changes are that the config file format has
   changed and support for single hyphen arguments was dropped.
 
-- `i18n.supportedLocales` is now only generated with the locales set in `i18n.defaultLocale` and `i18n.extraLocaleSettings`.
-  - This reduces the final system closure size by up to 200MB.
-  - If you require all locales installed, set the option to ``[ "all" ]``.
+- locales generated through `i18n.supportedLocales` now only contain the locales set in `i18n.defaultLocale` and `i18n.extraLocaleSettings`.
+  - Previously by default all locales where generated which used about 200MB.
+  - If you set a different locale in your desktop environment or `LC_*` variables then defined in the above listed options, you need to adjust your config to avoid breakages.
+  - If you require all locales installed, set ``i18n.supportedLocales = [ "all" ]``.
 
 - Deprecated settings `logrotate.paths` and `logrotate.extraConfig` have
   been removed. Please convert any uses to
