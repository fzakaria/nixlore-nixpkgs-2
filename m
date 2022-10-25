From: "MidAutumnMoon" <me@418.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/croc: set proper SystemCallFilter
Date: Tue, 25 Oct 2022 04:02:00 +0000
Message-ID: <197657.patch.ba8041fc2bf5@nixpkgs.nixlore.dev>
In-Reply-To: <197657@nixpkgs.nixlore.dev>
References: <197657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197657/commits/ba8041fc2bf51480e58b2985f184eb58a7777b4d
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/croc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/croc.nix b/nixos/modules/services/networking/croc.nix
index d3902611a625..45bfd447da45 100644
--- a/nixos/modules/services/networking/croc.nix
+++ b/nixos/modules/services/networking/croc.nix
@@ -72,7 +72,7 @@ in
         RuntimeDirectoryMode = "700";
         SystemCallFilter = [
           "@system-service"
-          "~@aio" "~@keyring" "~@memlock" "~@privileged" "~@resources" "~@setuid" "~@sync" "~@timer"
+          "~@aio" "~@keyring" "~@memlock" "~@privileged" "~@setuid" "~@sync" "~@timer"
         ];
         SystemCallArchitectures = "native";
         SystemCallErrorNumber = "EPERM";
