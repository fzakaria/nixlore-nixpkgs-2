From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unixODBCDrivers.mariadb: fix build with clang 16
Date: Fri, 06 Oct 2023 05:17:29 +0000
Message-ID: <259315.patch.989cc7ee3df7@nixpkgs.nixlore.dev>
In-Reply-To: <259315@nixpkgs.nixlore.dev>
References: <259315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259315/commits/989cc7ee3df7eee4fdf614920caf4c7d676be48b
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/unixODBCDrivers/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
index e692d58a7c86..7807e98ab7dd 100644
--- a/pkgs/development/libraries/unixODBCDrivers/default.nix
+++ b/pkgs/development/libraries/unixODBCDrivers/default.nix
@@ -78,6 +78,7 @@
       "-DWITH_OPENSSL=ON"
       # on darwin this defaults to ON but we want to build against unixODBC
       "-DWITH_IODBC=OFF"
+      "-DCMAKE_C_FLAGS=\"-std=gnu89\""
     ];
 
     # see the top of the file for an explanation
