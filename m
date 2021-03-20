From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] !fixup add myself as maintainer for the module
Date: Sat, 20 Mar 2021 23:01:13 +0000
Message-ID: <117073.patch.76d9fe762903@nixpkgs.nixlore.dev>
In-Reply-To: <117073@nixpkgs.nixlore.dev>
References: <117073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117073/commits/76d9fe7629036a065b80d795ec7a3405ea7bd232
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/inspircd.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/networking/inspircd.nix b/nixos/modules/services/networking/inspircd.nix
index fcac8d34cce6..8cb2b406ee28 100644
--- a/nixos/modules/services/networking/inspircd.nix
+++ b/nixos/modules/services/networking/inspircd.nix
@@ -6,6 +6,10 @@ let
   configFile = pkgs.writeText "inspircd.conf" cfg.config;
 
 in {
+  meta = {
+    maintainers = [ lib.maintainers.sternenseemann ];
+  };
+
   options = {
     services.inspircd = {
       enable = lib.mkEnableOption "InspIRCd";
