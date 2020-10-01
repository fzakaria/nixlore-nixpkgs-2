From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/mysql: put the bullet points in a listing
Date: Thu, 01 Oct 2020 21:37:25 +0000
Message-ID: <99333.patch.7061a3a4dc9d@nixpkgs.nixlore.dev>
In-Reply-To: <99333@nixpkgs.nixlore.dev>
References: <99333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99333/commits/7061a3a4dc9d060925cf2113c193464ad1fd71df
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes them a lot more readable in the rendered HTML compared to
some inline dashes.
---
 nixos/doc/manual/release-notes/rl-2009.xml | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
index e599820d965e..ff61108d7cbf 100644
--- a/nixos/doc/manual/release-notes/rl-2009.xml
+++ b/nixos/doc/manual/release-notes/rl-2009.xml
@@ -116,15 +116,24 @@ services.mysql.initialScript = pkgs.writeText "mariadb-init.sql" ''
       MySQL server is now started with additional systemd sandbox/hardening options for better security. The PrivateTmp, ProtectHome, and ProtectSystem options
       may be problematic when MySQL is attempting to read from or write to your filesystem anywhere outside of its own state directory, for example when
       calling <literal>LOAD DATA INFILE or SELECT * INTO OUTFILE</literal>. In this scenario a variant of the following may be required:
-        - allow MySQL to read from /home and /tmp directories when using <literal>LOAD DATA INFILE</literal>
+      <itemizedlist>
+       <listitem>
+        <para>allow MySQL to read from /home and /tmp directories when using <literal>LOAD DATA INFILE</literal>
 <programlisting>
 systemd.services.mysql.serviceConfig.ProtectHome = lib.mkForce "read-only";
 </programlisting>
-        - allow MySQL to write to custom folder <literal>/var/data</literal> when using <literal>SELECT * INTO OUTFILE</literal>, assuming the mysql user has write
-          access to <literal>/var/data</literal>
+        </para>
+       </listitem>
+      <listitem>
+       <para>
+        allow MySQL to write to custom folder <literal>/var/data</literal> when using <literal>SELECT * INTO OUTFILE</literal>, assuming the mysql user has write
+        access to <literal>/var/data</literal>
 <programlisting>
 systemd.services.mysql.serviceConfig.ReadWritePaths = [ "/var/data" ];
 </programlisting>
+</para>
+      </listitem>
+     </itemizedlist>
     </para>
     <para>
       The MySQL service no longer runs its <literal>systemd</literal> service startup script as <literal>root</literal> anymore. A dedicated non <literal>root</literal>
