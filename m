From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/33] lib/systems/default.nix: fix darwin missing bootstrap url for platform x86_64-apple-darwin-
Date: Wed, 31 May 2023 16:54:21 +0000
Message-ID: <235230.patch.021526a36435@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230/commits/021526a36435f0497daf1bd3d9b4cfecdb408fce
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 9894d2e570b4..acc1291db73f 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -325,7 +325,7 @@ rec {
             }.${cpu.name} or cpu.name;
             vendor_ = final.rust.platform.vendor;
           in rust.config
-            or "${cpu_}-${vendor_}-${kernel.name}${lib.optionalString (abi.name != "unknown") "-${abi.name}"}";
+            or "${cpu_}-${vendor_}-${kernel.name}${lib.optionalString (abi.name != "unknown" && abi.name != "") "-${abi.name}"}";
 
           # The name of the rust target if it is standard, or the json file
           # containing the custom target spec.
