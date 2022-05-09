From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/23] nixos/activation/bootspec: fixup improper $out substitution
Date: Mon, 09 May 2022 19:16:45 +0000
Message-ID: <172237.patch.5af481f67f29@nixpkgs.nixlore.dev>
In-Reply-To: <172237@nixpkgs.nixlore.dev>
References: <172237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172237/commits/5af481f67f2967bf7db0a05053331c4b9d4906f7
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/bootspec.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/activation/bootspec.nix b/nixos/modules/system/activation/bootspec.nix
index 99cc6f537497..da76bf9084af 100644
--- a/nixos/modules/system/activation/bootspec.nix
+++ b/nixos/modules/system/activation/bootspec.nix
@@ -44,8 +44,8 @@ let
               .v1.init = $init
             ''
             "--sort-keys"
-            "--arg" "toplevel" "$out"
-            "--arg" "init" "$out/init"
+            "--arg" "toplevel" "${placeholder "out"}"
+            "--arg" "init" "${placeholder "out"}/init"
           ] + " < ${json}";
 
           # We slurp all specialisations and inject them as values, such that
