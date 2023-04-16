From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] at-spi2-core: use availableOn
Date: Sun, 16 Apr 2023 18:29:25 +0000
Message-ID: <226513.patch.e0caa91427d6@nixpkgs.nixlore.dev>
In-Reply-To: <226513@nixpkgs.nixlore.dev>
References: <226513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226513/commits/e0caa91427d6d06e86f6a812accdf073f77b3a1a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 221f2fe6938fec92700e3577419d442e58b4a21f used `isLinux` to
control systemd inclusion; let's use `availableOn` for more accurate
results.
---
 pkgs/development/libraries/at-spi2-core/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/at-spi2-core/default.nix b/pkgs/development/libraries/at-spi2-core/default.nix
index 4502b4afa38d..926dd9b04fba 100644
--- a/pkgs/development/libraries/at-spi2-core/default.nix
+++ b/pkgs/development/libraries/at-spi2-core/default.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     libXi
     # libXext is a transitive dependency of libXi
     libXext
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+  ] ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform systemd) [
     # libsystemd is a needed for dbus-broker support
     systemd
   ];
