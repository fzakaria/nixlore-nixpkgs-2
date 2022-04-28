From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] platforms.nix: use `inherit` syntax
Date: Thu, 28 Apr 2022 06:48:19 +0000
Message-ID: <170737.patch.4d46ee8691f1@nixpkgs.nixlore.dev>
In-Reply-To: <170737@nixpkgs.nixlore.dev>
References: <170737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170737/commits/4d46ee8691f11a7c7f4592fb645b4ba4c49dfbe2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/platforms.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index 5290b67cde8a..447a02458257 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -564,7 +564,7 @@ rec {
 
     else if platform.isRiscV then riscv-multiplatform
 
-    else if platform.parsed.cpu == lib.systems.parse.cpuTypes.mipsel then (import ./examples.nix { lib = lib; }).mipsel-linux-gnu
+    else if platform.parsed.cpu == lib.systems.parse.cpuTypes.mipsel then (import ./examples.nix { inherit lib; }).mipsel-linux-gnu
 
     else if platform.parsed.cpu == lib.systems.parse.cpuTypes.powerpc64le then powernv
 
