From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] fix more
Date: Wed, 23 Nov 2022 10:58:32 +0000
Message-ID: <202497.patch.cd71dbc3d9f0@nixpkgs.nixlore.dev>
In-Reply-To: <202497@nixpkgs.nixlore.dev>
References: <202497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202497/commits/cd71dbc3d9f0ee66463a5b9662dea0e4734906bb
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/loader/external/external.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/loader/external/external.nix b/nixos/modules/system/boot/loader/external/external.nix
index a2b02a7d53e7..fd764e764302 100644
--- a/nixos/modules/system/boot/loader/external/external.nix
+++ b/nixos/modules/system/boot/loader/external/external.nix
@@ -8,12 +8,12 @@ let
     ${if cfg.passBootspec then
     ''
       echo "Passing bootspec to bootloader installer"
-      ${cfg.installHook} $out/bootspec/boot.v1.json
+      ${cfg.installHook} "$1/bootspec/boot.v1.json"
     ''
     else
     ''
       echo "Passing top-level to bootloader install"
-      ${cfg.installHook} $out
+      ${cfg.installHook} "$1"
     ''
     }
   '';
