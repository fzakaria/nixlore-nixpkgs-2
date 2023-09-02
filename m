From: "zzzsyyy" <me@zzzsy.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/dae: add confgFile option
Date: Sat, 02 Sep 2023 17:04:02 +0000
Message-ID: <252978.patch.8f070876da87@nixpkgs.nixlore.dev>
In-Reply-To: <252978@nixpkgs.nixlore.dev>
References: <252978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252978/commits/8f070876da873e8b26480a95945dad369b2bd73a
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: oluceps <nixos@oluceps.uk>
---
 nixos/modules/services/networking/dae.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/networking/dae.nix b/nixos/modules/services/networking/dae.nix
index e77a3e1a0c072..ee0ca25d34eb6 100644
--- a/nixos/modules/services/networking/dae.nix
+++ b/nixos/modules/services/networking/dae.nix
@@ -69,6 +69,14 @@ in
         '';
       };
 
+      configFile = mkOption {
+        type = types.path;
+        default = "/etc/dae/config.dae";
+        example = "/path/to/your/config.dae";
+        description = mdDoc ''
+          The path of dae config file, end with `.dae`.
+        '';
+      };
 
       config = mkOption {
         type = types.str;
