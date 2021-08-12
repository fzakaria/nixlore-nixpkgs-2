From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] pkgs/clonehero: include version in store path
Date: Thu, 12 Aug 2021 06:40:26 +0000
Message-ID: <133591.patch.62d5feb48751@nixpkgs.nixlore.dev>
In-Reply-To: <133591@nixpkgs.nixlore.dev>
References: <133591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133591/commits/62d5feb4875180ed9c59b0268cc81039f83aec30
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/clonehero/fhs-wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/clonehero/fhs-wrapper.nix b/pkgs/games/clonehero/fhs-wrapper.nix
index 97758b2c1fab..2acb7131a707 100644
--- a/pkgs/games/clonehero/fhs-wrapper.nix
+++ b/pkgs/games/clonehero/fhs-wrapper.nix
@@ -17,7 +17,7 @@ let
   };
 in
 buildFHSUserEnv {
-  inherit name;
+  name = "${name}-${clonehero-unwrapped.version}";
   inherit (clonehero-unwrapped) meta;
 
   # Clone Hero has /usr/share/fonts hard-coded in its binary for looking up fonts.
