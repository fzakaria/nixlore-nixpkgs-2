From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/53] nixos/manual: normalize <code> -> <literal>
Date: Wed, 04 Jan 2023 08:06:39 +0000
Message-ID: <208983.patch.d60f02b75353@nixpkgs.nixlore.dev>
In-Reply-To: <208983@nixpkgs.nixlore.dev>
References: <208983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208983/commits/d60f02b75353fd3a3c0537d04b9e0cd50a5ffb4c
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

markdown can only translate to <literal>, so normalize to that or to
other more appropriate tags.
---
 nixos/modules/services/backup/borgbackup.xml | 2 +-
 nixos/modules/services/matrix/synapse.xml    | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/backup/borgbackup.xml b/nixos/modules/services/backup/borgbackup.xml
index 5d7ff21587ff..770a06b37833 100644
--- a/nixos/modules/services/backup/borgbackup.xml
+++ b/nixos/modules/services/backup/borgbackup.xml
@@ -97,7 +97,7 @@ ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAID78zmOyA+5uPG4Ot0hfAy+sLDPU1L4AiIoRYEIVbbQ/
   <para>The following NixOS snippet creates an hourly backup to the service
     (on the host nixos) as created in the section above. We assume
     that you have stored a secret passphrasse in the file
-    <code>/run/keys/borgbackup_passphrase</code>, which should be only
+    <filename>/run/keys/borgbackup_passphrase</filename>, which should be only
     accessible by root
   </para>
   <para>
diff --git a/nixos/modules/services/matrix/synapse.xml b/nixos/modules/services/matrix/synapse.xml
index 43ec42b3e748..f25ef3b0ea11 100644
--- a/nixos/modules/services/matrix/synapse.xml
+++ b/nixos/modules/services/matrix/synapse.xml
@@ -233,8 +233,8 @@ registration_shared_secret: your-very-secret-secret
    <link xlink:href="https://element.io/blog/welcome-to-element/">Element introductory blog post</link>
    for more information. The following snippet can be optionally added to the code before
    to complete the synapse installation with a web client served at
-   <code>https://element.myhostname.example.org</code> and
-   <code>https://element.example.org</code>. Alternatively, you can use the hosted
+   <literal>https://element.myhostname.example.org</literal> and
+   <literal>https://element.example.org</literal>. Alternatively, you can use the hosted
    copy at <link xlink:href="https://app.element.io/">https://app.element.io/</link>,
    or use other web clients or native client applications. Due to the
    <literal>/.well-known</literal> urls set up done above, many clients should
