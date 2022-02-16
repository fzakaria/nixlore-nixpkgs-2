From: "Taeer Bar-Yam" <taeer@bar-yam.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules/postgresql: correct manual
Date: Wed, 16 Feb 2022 21:43:10 +0000
Message-ID: <160380.patch.af5f4b4958c8@nixpkgs.nixlore.dev>
In-Reply-To: <160380@nixpkgs.nixlore.dev>
References: <160380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160380/commits/af5f4b4958c86bf429a1ac00a6e5c626a6b0998e
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the manual outdatedly states that you must manually specify a version
for postgresql, but in fact it is automatically determined based on
stateVersion
---
 nixos/modules/services/databases/postgresql.xml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/postgresql.xml b/nixos/modules/services/databases/postgresql.xml
index 0ca9f3faed21..de75a0e95dfd 100644
--- a/nixos/modules/services/databases/postgresql.xml
+++ b/nixos/modules/services/databases/postgresql.xml
@@ -26,7 +26,8 @@
 <xref linkend="opt-services.postgresql.enable"/> = true;
 <xref linkend="opt-services.postgresql.package"/> = pkgs.postgresql_11;
 </programlisting>
-   Note that you are required to specify the desired version of PostgreSQL (e.g. <literal>pkgs.postgresql_11</literal>). Since upgrading your PostgreSQL version requires a database dump and reload (see below), NixOS cannot provide a default value for <xref linkend="opt-services.postgresql.package"/> such as the most recent release of PostgreSQL.
+   Note that unless specified manually, the version of PostgreSQL is tied to <link xlink:href="options.html#opt-system.stateVersion">stateVersion</link>. Since upgrading your PostgreSQL version requires a database dump and reload (see below), NixOS cannot update <xref linkend="opt-services.postgresql.package"/> automatically to the most recent release of PostgreSQL.
+
   </para>
 
 <!--
