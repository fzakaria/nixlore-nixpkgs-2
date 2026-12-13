From: "Devin Droddy" <devin@justdeeevin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ly: fix references to old `tty` option`
Date: Sun, 13 Dec 2026 18:53:48 +0000
Message-ID: <601969.patch.5ef3d735f487@nixpkgs.nixlore.dev>
In-Reply-To: <601969@nixpkgs.nixlore.dev>
References: <601969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601969/commits/5ef3d735f48730c7996f288c2e98f560e61aaf2e
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/display-managers/ly.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
index aebd26c23da5..0076eb0e6763 100644
--- a/nixos/modules/services/display-managers/ly.nix
+++ b/nixos/modules/services/display-managers/ly.nix
@@ -228,7 +228,7 @@ in
         serviceConfig = {
           Type = "idle";
           StandardInput = "tty";
-          TTYPath = "/dev/tty${toString finalConfig.tty}";
+          TTYPath = "/dev/tty${toString finalConfig.x_vt}";
           TTYReset = "yes";
           TTYVHangup = "yes";
         };
