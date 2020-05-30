From: "_" <a@b.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onedrive: 2.3.13 ->! 2.4.2
Date: Sat, 30 May 2020 04:04:58 +0000
Message-ID: <89198.patch.1237db4520be@nixpkgs.nixlore.dev>
In-Reply-To: <89198@nixpkgs.nixlore.dev>
References: <89198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89198/commits/1237db4520bef20e8b73899b6720e7cdffbeccaf
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2009.xml             | 5 +++++
 pkgs/applications/networking/sync/onedrive/default.nix | 6 +++---
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
index e17e8ac24d13..161cc1b3ea3f 100644
--- a/nixos/doc/manual/release-notes/rl-2009.xml
+++ b/nixos/doc/manual/release-notes/rl-2009.xml
@@ -154,6 +154,11 @@ services.mysql.initialScript = pkgs.writeText "mariadb-init.sql" ''
 }</programlisting>
     </para>
    </listitem>
+   <listitem>
+    <para>
+      The package <package>onedrive</package> needs the end user to reauthorize the client for all the accounts. Details can be found in the upstream package's <link xlink:href="https://github.com/abraunegg/onedrive/issues/835">issue #835</link>.
+    </para>
+   </listitem>
    <listitem>
     <para>
       The <link linkend="opt-services.supybot.enable">supybot</link> module now uses <literal>/var/lib/supybot</literal>
diff --git a/pkgs/applications/networking/sync/onedrive/default.nix b/pkgs/applications/networking/sync/onedrive/default.nix
index 636761d2aaff..dbf4571070c8 100644
--- a/pkgs/applications/networking/sync/onedrive/default.nix
+++ b/pkgs/applications/networking/sync/onedrive/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "onedrive";
-  version = "2.3.13";
+  version = "2.4.2";
 
   src = fetchFromGitHub {
     owner = "abraunegg";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0bcsrfh1g7bdlcp0zjn6np88qzpn5frv61lzxz9b2ayxf7wyybvi";
+    sha256 = "10s33p1xzq9c5n1bxv9n7n31afxgx9i6c17w0xgxdrma75micm3a";
   };
 
   nativeBuildInputs = [ dmd pkgconfig ];
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
     description = "A complete tool to interact with OneDrive on Linux";
     homepage = "https://github.com/abraunegg/onedrive";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ srgom ianmjones ];
+    maintainers = with maintainers; [];
     platforms = platforms.linux;
   };
 }
