From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] manual/installation: don't recommend to use useradd for creating users
Date: Thu, 27 May 2021 16:02:24 +0000
Message-ID: <124602.patch.4d286b895f2d@nixpkgs.nixlore.dev>
In-Reply-To: <124602@nixpkgs.nixlore.dev>
References: <124602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124602/commits/4d286b895f2d15cbf342848585eb1bfd060571f1
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../installation/installing.chapter.xml       | 31 +++++++++++--------
 .../manual/installation/installing.chapter.md | 25 ++++++++-------
 2 files changed, 32 insertions(+), 24 deletions(-)

diff --git a/nixos/doc/manual/from_md/installation/installing.chapter.xml b/nixos/doc/manual/from_md/installation/installing.chapter.xml
index 19ff841f5a67..7a22b62aaadf 100644
--- a/nixos/doc/manual/from_md/installation/installing.chapter.xml
+++ b/nixos/doc/manual/from_md/installation/installing.chapter.xml
@@ -502,19 +502,24 @@ OK
         </para>
         <para>
           As the last step, <literal>nixos-install</literal> will ask
-          you to set the password for the <literal>root</literal> user,
-          e.g.
+          you to set the password for an admin user or the
+          <literal>root</literal> user, e.g.
         </para>
         <programlisting>
-setting root password...
+Please supply the username of an admin user and a new password.
+Supplying no username will cause no password to be set.
+
+Valid admin users are: jane root
+Username: jane
+setting jane password...
 New password: ***
 Retype new password: ***
 </programlisting>
         <note>
           <para>
             For unattended installations, it is possible to use
-            <literal>nixos-install --no-root-passwd</literal> in order
-            to disable the password prompt entirely.
+            <literal>nixos-install &lt; /dev/null</literal> in order to
+            disable the password prompt entirely.
           </para>
         </note>
       </listitem>
@@ -538,17 +543,17 @@ Retype new password: ***
           something goes wrong.
         </para>
         <para>
-          You should log in and change the <literal>root</literal>
-          password with <literal>passwd</literal>.
+          Use your declared user account to log in. If you didn’t
+          declare one, you should still be able to log in using
+          <literal>root</literal> user.
         </para>
         <para>
-          You’ll probably want to create some user accounts as well,
-          which can be done with <literal>useradd</literal>:
+          Note that some graphical display managers like SDDM do not
+          allow <literal>root</literal> login by default so you might
+          need to switch to TTY. Head to
+          <xref linkend="sec-user-management" /> for more info regarding
+          declaring user accounts.
         </para>
-        <programlisting>
-$ useradd -c 'Eelco Dolstra' -m eelco
-$ passwd eelco
-</programlisting>
         <para>
           You may also want to install some software. This will be
           covered in <xref linkend="sec-package-management" />.
diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
index 7e830f8e4583..2e87ce8bf1f0 100644
--- a/nixos/doc/manual/installation/installing.chapter.md
+++ b/nixos/doc/manual/installation/installing.chapter.md
@@ -354,17 +354,22 @@ Use the following commands:
     fixing your `configuration.nix`.
 
     As the last step, `nixos-install` will ask you to set the password
-    for the `root` user, e.g.
+    for an admin user or the `root` user, e.g.
 
     ```plain
-    setting root password...
+    Please supply the username of an admin user and a new password.
+    Supplying no username will cause no password to be set.
+
+    Valid admin users are: jane root
+    Username: jane
+    setting jane password...
     New password: ***
     Retype new password: ***
     ```
 
     ::: {.note}
     For unattended installations, it is possible to use
-    `nixos-install --no-root-passwd` in order to disable the password
+    `nixos-install < /dev/null` in order to disable the password
     prompt entirely.
     :::
 
@@ -381,15 +386,13 @@ Use the following commands:
     menu. This allows you to easily roll back to a previous
     configuration if something goes wrong.
 
-    You should log in and change the `root` password with `passwd`.
-
-    You'll probably want to create some user accounts as well, which can
-    be done with `useradd`:
+    Use your declared user account to log in. If you didn't declare one,
+    you should still be able to log in using `root` user.
 
-    ```ShellSession
-    $ useradd -c 'Eelco Dolstra' -m eelco
-    $ passwd eelco
-    ```
+    Note that some graphical display managers like SDDM do not allow
+    `root` login by default so you might need to switch to TTY.
+    Head to [](#sec-user-management) for more info regarding
+    declaring user accounts.
 
     You may also want to install some software. This will be covered in
     [](#sec-package-management).
