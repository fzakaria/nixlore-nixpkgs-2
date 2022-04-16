From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/adapters.nix: disable stackprotector hardening on 64-bit powerpc during static-only stages of stdenv bootstrap
Date: Sat, 16 Apr 2022 23:30:45 +0000
Message-ID: <168983.patch.f5e5e78a3afd@nixpkgs.nixlore.dev>
In-Reply-To: <168983@nixpkgs.nixlore.dev>
References: <168983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168983/commits/f5e5e78a3afd00b6c11190ad26f9f9bf170c982c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/adapters.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 9884c219ff60..9b5c894aa32d 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -87,6 +87,7 @@ rec {
         ];
         cmakeFlags = (args.cmakeFlags or []) ++ [ "-DBUILD_SHARED_LIBS:BOOL=OFF" ];
         mesonFlags = (args.mesonFlags or []) ++ [ "-Ddefault_library=static" ];
+        hardeningDisable = (args.hardeningDisable or []) ++ (if stdenv.hostPlatform.isPower then [ "stackprotector" ] else []);
       });
     });
 
