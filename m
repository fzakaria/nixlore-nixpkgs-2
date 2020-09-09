From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jellyfin: document stateVersion 20.09 in release notes
Date: Wed, 09 Sep 2020 16:05:21 +0000
Message-ID: <97558.patch.57414330cea3@nixpkgs.nixlore.dev>
In-Reply-To: <97558@nixpkgs.nixlore.dev>
References: <97558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97558/commits/57414330cea3dcfd897f79a244ec2bb5613d724c
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ad48050cadd58e45c6d065601474a3a9d98f863c)
---
 nixos/doc/manual/release-notes/rl-2009.xml | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
index 0b862e7968ed..470bd46c1683 100644
--- a/nixos/doc/manual/release-notes/rl-2009.xml
+++ b/nixos/doc/manual/release-notes/rl-2009.xml
@@ -1095,6 +1095,16 @@ CREATE ROLE postgres LOGIN SUPERUSER;
      New option <xref linkend="opt-services.caddy.adapter"/> has been added.
     </para>
    </listitem>
+   <listitem>
+    <para>
+     The <link linkend="opt-services.jellyfin.enable">jellyfin</link> module will use and stay on the Jellyfin version <literal>10.5.5</literal>
+     if <literal>stateVersion</literal> is lower than <literal>20.09</literal>. This is because significant changes were made to the database schema,
+     and it is highly recommended to backup your instance before upgrading. After making your backup, you can upgrade to the latest version either by
+     setting your <literal>stateVersion</literal> to <literal>20.09</literal> or higher, or set the <option>services.jellyfin.package</option> to
+     <literal>pkgs.jellyfin</literal>. If you do not wish to upgrade Jellyfin, but want to change your <literal>stateVersion</literal>, you can set
+     the value of <option>services.jellyfin.package</option> to <literal>pkgs.jellyfin_10_5</literal>.
+    </para>
+   </listitem>
   </itemizedlist>
  </section>
 
