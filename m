From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/53] nixos/weechat: convert manual chapter to MD
Date: Wed, 04 Jan 2023 08:07:06 +0000
Message-ID: <208983.patch.8c17c417a168@nixpkgs.nixlore.dev>
In-Reply-To: <208983@nixpkgs.nixlore.dev>
References: <208983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208983/commits/8c17c417a1687df44fa9a672e47fc43ef627db59
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/weechat.md  | 46 +++++++++++++
 nixos/modules/services/misc/weechat.nix |  2 +
 nixos/modules/services/misc/weechat.xml | 91 ++++++++++++-------------
 3 files changed, 91 insertions(+), 48 deletions(-)
 create mode 100644 nixos/modules/services/misc/weechat.md

diff --git a/nixos/modules/services/misc/weechat.md b/nixos/modules/services/misc/weechat.md
new file mode 100644
index 000000000000..21f41be5b4a0
--- /dev/null
+++ b/nixos/modules/services/misc/weechat.md
@@ -0,0 +1,46 @@
+# WeeChat {#module-services-weechat}
+
+[WeeChat](https://weechat.org/) is a fast and
+extensible IRC client.
+
+## Basic Usage {#module-services-weechat-basic-usage}
+
+By default, the module creates a
+[`systemd`](https://www.freedesktop.org/wiki/Software/systemd/)
+unit which runs the chat client in a detached
+[`screen`](https://www.gnu.org/software/screen/)
+session.
+
+This can be done by enabling the `weechat` service:
+```
+{ ... }:
+
+{
+  services.weechat.enable = true;
+}
+```
+
+The service is managed by a dedicated user named `weechat`
+in the state directory `/var/lib/weechat`.
+
+## Re-attaching to WeeChat {#module-services-weechat-reattach}
+
+WeeChat runs in a screen session owned by a dedicated user. To explicitly
+allow your another user to attach to this session, the
+`screenrc` needs to be tweaked by adding
+[multiuser](https://www.gnu.org/software/screen/manual/html_node/Multiuser.html#Multiuser)
+support:
+```
+{
+  programs.screen.screenrc = ''
+    multiuser on
+    acladd normal_user
+  '';
+}
+```
+Now, the session can be re-attached like this:
+```
+screen -x weechat/weechat-screen
+```
+
+*The session name can be changed using [services.weechat.sessionName.](options.html#opt-services.weechat.sessionName)*
diff --git a/nixos/modules/services/misc/weechat.nix b/nixos/modules/services/misc/weechat.nix
index 663a767a0c18..3fa408d9c88f 100644
--- a/nixos/modules/services/misc/weechat.nix
+++ b/nixos/modules/services/misc/weechat.nix
@@ -59,5 +59,7 @@ in
       };
   };
 
+  # Don't edit the docbook xml directly, edit the md and generate it:
+  # `pandoc weechat.md -t docbook --top-level-division=chapter --extract-media=media -f markdown+smart --lua-filter ../../../../doc/build-aux/pandoc-filters/myst-reader/roles.lua --lua-filter ../../../../doc/build-aux/pandoc-filters/docbook-writer/rst-roles.lua > weechat.xml`
   meta.doc = ./weechat.xml;
 }
diff --git a/nixos/modules/services/misc/weechat.xml b/nixos/modules/services/misc/weechat.xml
index ceabd67060cb..596acbb927b5 100644
--- a/nixos/modules/services/misc/weechat.xml
+++ b/nixos/modules/services/misc/weechat.xml
@@ -1,50 +1,45 @@
-<chapter xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xmlns:xi="http://www.w3.org/2001/XInclude"
-         version="5.0"
-         xml:id="module-services-weechat">
- <title>WeeChat</title>
- <para>
-  <link xlink:href="https://weechat.org/">WeeChat</link> is a fast and
-  extensible IRC client.
- </para>
- <section xml:id="module-services-weechat-basic-usage">
-  <title>Basic Usage</title>
-
+<chapter xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xml:id="module-services-weechat">
+  <title>WeeChat</title>
   <para>
-   By default, the module creates a
-   <link xlink:href="https://www.freedesktop.org/wiki/Software/systemd/"><literal>systemd</literal></link>
-   unit which runs the chat client in a detached
-   <link xlink:href="https://www.gnu.org/software/screen/"><literal>screen</literal></link>
-   session.
+    <link xlink:href="https://weechat.org/">WeeChat</link> is a fast and
+    extensible IRC client.
   </para>
-
-  <para>
-   This can be done by enabling the <literal>weechat</literal> service:
-<programlisting>
+  <section xml:id="module-services-weechat-basic-usage">
+    <title>Basic Usage</title>
+    <para>
+      By default, the module creates a
+      <link xlink:href="https://www.freedesktop.org/wiki/Software/systemd/"><literal>systemd</literal></link>
+      unit which runs the chat client in a detached
+      <link xlink:href="https://www.gnu.org/software/screen/"><literal>screen</literal></link>
+      session.
+    </para>
+    <para>
+      This can be done by enabling the <literal>weechat</literal>
+      service:
+    </para>
+    <programlisting>
 { ... }:
 
 {
   services.weechat.enable = true;
 }
 </programlisting>
-  </para>
-
-  <para>
-   The service is managed by a dedicated user named <literal>weechat</literal>
-   in the state directory <literal>/var/lib/weechat</literal>.
-  </para>
- </section>
- <section xml:id="module-services-weechat-reattach">
-  <title>Re-attaching to WeeChat</title>
-
-  <para>
-   WeeChat runs in a screen session owned by a dedicated user. To explicitly
-   allow your another user to attach to this session, the
-   <literal>screenrc</literal> needs to be tweaked by adding
-   <link xlink:href="https://www.gnu.org/software/screen/manual/html_node/Multiuser.html#Multiuser">multiuser</link>
-   support:
-<programlisting>
+    <para>
+      The service is managed by a dedicated user named
+      <literal>weechat</literal> in the state directory
+      <literal>/var/lib/weechat</literal>.
+    </para>
+  </section>
+  <section xml:id="module-services-weechat-reattach">
+    <title>Re-attaching to WeeChat</title>
+    <para>
+      WeeChat runs in a screen session owned by a dedicated user. To
+      explicitly allow your another user to attach to this session, the
+      <literal>screenrc</literal> needs to be tweaked by adding
+      <link xlink:href="https://www.gnu.org/software/screen/manual/html_node/Multiuser.html#Multiuser">multiuser</link>
+      support:
+    </para>
+    <programlisting>
 {
   programs.screen.screenrc = ''
     multiuser on
@@ -52,15 +47,15 @@
   '';
 }
 </programlisting>
-   Now, the session can be re-attached like this:
-<programlisting>
+    <para>
+      Now, the session can be re-attached like this:
+    </para>
+    <programlisting>
 screen -x weechat/weechat-screen
 </programlisting>
-  </para>
-
-  <para>
-   <emphasis>The session name can be changed using
-   <link linkend="opt-services.weechat.sessionName">services.weechat.sessionName.</link></emphasis>
-  </para>
- </section>
+    <para>
+      <emphasis>The session name can be changed using
+      <link xlink:href="options.html#opt-services.weechat.sessionName">services.weechat.sessionName.</link></emphasis>
+    </para>
+  </section>
 </chapter>
