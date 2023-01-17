From: "Luis De Siqueira" <luis@pleme.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] add devMode option
Date: Tue, 17 Jan 2023 21:19:47 +0000
Message-ID: <211287.patch.cdbb51ba6831@nixpkgs.nixlore.dev>
In-Reply-To: <211287@nixpkgs.nixlore.dev>
References: <211287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211287/commits/cdbb51ba6831f6cb3cebd3308a54d303340d8d3b
X-GitHub-Login: drzln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/consul.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
index efc59d192a00..dd77f25f3a80 100644
--- a/nixos/modules/services/networking/consul.nix
+++ b/nixos/modules/services/networking/consul.nix
@@ -50,6 +50,14 @@ in
         '';
       };
 
+      devMode = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Run agent in development mode
+        '';
+      };
+
       leaveOnStop = mkOption {
         type = types.bool;
         default = false;
