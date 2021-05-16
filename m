From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] akonadi: fix path to kio_version.h
Date: Sun, 16 May 2021 19:35:35 +0000
Message-ID: <123279.patch.13cb2b00e8ef@nixpkgs.nixlore.dev>
In-Reply-To: <123279@nixpkgs.nixlore.dev>
References: <123279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123279/commits/13cb2b00e8ef8cb86612ed265eb3ffa6d154005c
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/akonadi/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/kde/akonadi/default.nix b/pkgs/applications/kde/akonadi/default.nix
index c860586e7164..f4e4c8223509 100644
--- a/pkgs/applications/kde/akonadi/default.nix
+++ b/pkgs/applications/kde/akonadi/default.nix
@@ -34,5 +34,6 @@ mkDerivation {
     ''-DNIXPKGS_POSTGRES_PG_UPGRADE=\"\"''
     ''-DNIXPKGS_POSTGRES_INITDB=\"\"''
     ''-DNIX_OUT=\"${placeholder "out"}\"''
+    ''-I${lib.getDev kio}/include/KF5''  # Fixes: kio_version.h: No such file or directory
   ];
 }
