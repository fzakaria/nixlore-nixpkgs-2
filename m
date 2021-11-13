From: "zseri" <zseri.devel@ytrizja.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] checksec: consolidate mkdir+install -> install -D -t
Date: Sat, 13 Nov 2021 16:49:48 +0000
Message-ID: <145773.patch.47e89c7bc09a@nixpkgs.nixlore.dev>
In-Reply-To: <145773@nixpkgs.nixlore.dev>
References: <145773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145773/commits/47e89c7bc09a9211ac940830c1effda32cc4dfe5
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/checksec/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/checksec/default.nix b/pkgs/os-specific/linux/checksec/default.nix
index 7db46c6ff529..cec911585216 100644
--- a/pkgs/os-specific/linux/checksec/default.nix
+++ b/pkgs/os-specific/linux/checksec/default.nix
@@ -38,8 +38,7 @@ stdenv.mkDerivation rec {
       ];
     in
     ''
-      mkdir -p $out/bin
-      install checksec $out/bin
+      install -D -t $out/bin checksec
       substituteInPlace $out/bin/checksec \
         --replace /lib/libc.so.6 ${glibc.out}/lib/libc.so.6 \
         --replace "/usr/bin/id -" "${coreutils}/bin/id -" \
