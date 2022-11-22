From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msmtp: need ping from inetutils on darwin
Date: Tue, 22 Nov 2022 01:49:15 +0000
Message-ID: <202277.patch.20ea0daa41be@nixpkgs.nixlore.dev>
In-Reply-To: <202277@nixpkgs.nixlore.dev>
References: <202277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202277/commits/20ea0daa41beca141478566642f719730d27fe9b
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/msmtp/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/msmtp/default.nix b/pkgs/applications/networking/msmtp/default.nix
index 8006d81c9298..0f08bfdd063a 100644
--- a/pkgs/applications/networking/msmtp/default.nix
+++ b/pkgs/applications/networking/msmtp/default.nix
@@ -10,6 +10,7 @@
 , gnugrep
 , gnutls
 , gsasl
+, inetutils
 , libidn2
 , netcat-gnu
 , texinfo
@@ -102,15 +103,22 @@ let
           gnugrep
           netcat-gnu
           which
-        ] ++ optionals withSystemd [ systemd ];
+        ]
+        ++ optionals stdenv.isDarwin [ inetutils ]
+        ++ optionals withSystemd [ systemd ];
         execer = [
           "cannot:${getBin binaries}/bin/msmtp"
           "cannot:${getBin netcat-gnu}/bin/nc"
-        ] ++ optionals withSystemd [
+        ]
+        ++ optionals stdenv.isDarwin [
+          "cannot:${getBin inetutils}/bin/ping"
+        ]
+        ++ optionals withSystemd [
           "cannot:${getBin systemd}/bin/systemd-cat"
         ];
         fix."$MSMTP" = [ "msmtp" ];
-        fake.external = [ "ping" ]
+        fake.external = [ ]
+          ++ optionals stdenv.isLinux [ "ping" ]
           ++ optionals (!withSystemd) [ "systemd-cat" ];
       };
 
