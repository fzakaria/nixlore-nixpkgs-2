From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php.extensions.smbclient: init at 1.0.4
Date: Tue, 09 Feb 2021 14:26:28 +0000
Message-ID: <112525.patch.6ae0ce2deafe@nixpkgs.nixlore.dev>
In-Reply-To: <112525@nixpkgs.nixlore.dev>
References: <112525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112525/commits/6ae0ce2deafe9f3e05a42bbba44e64d0d30040c0
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 518fdf5d7929..0e52edb58115 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -773,6 +773,20 @@ in
       meta.maintainers = lib.teams.php.members;
     };
 
+    smbclient = buildPecl {
+      pname = "smbclient";
+      version = "1.0.4";
+      sha256 = "07p72m5kbdyp3r1mfxhiayzdvymhc8afwcxa9s86m96sxbmlbbp8";
+
+      # TODO: remove this when upstream merges a fix - https://github.com/eduardok/libsmbclient-php/pull/66
+      LIBSMBCLIENT_INCDIR = "${pkgs.samba.dev}/include/samba-4.0";
+
+      nativeBuildInputs = [ pkgs.pkg-config ];
+      buildInputs = [ pkgs.samba ];
+
+      meta.maintainers = lib.teams.php.members;
+    };
+
     sqlsrv = buildPecl {
       version = "5.8.1";
       pname = "sqlsrv";
