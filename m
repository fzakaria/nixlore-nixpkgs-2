From: "Vince van Oosten" <techhazard@codeforyouand.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] use types.path for authUserPassFile
Date: Fri, 23 Jun 2023 00:16:27 +0000
Message-ID: <239268.patch.3fcece8b72ea@nixpkgs.nixlore.dev>
In-Reply-To: <239268@nixpkgs.nixlore.dev>
References: <239268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239268/commits/3fcece8b72eac28d584709fbea946279766cd1f9
X-GitHub-Login: techhazard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/openvpn.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
index f7a05b7a15f1..8473ebc58a8c 100644
--- a/nixos/modules/services/networking/openvpn.nix
+++ b/nixos/modules/services/networking/openvpn.nix
@@ -195,7 +195,7 @@ in
           authUserPassFile = mkOption {
             default = null;
             description = ''Specify a file path to use as `auth-user-pass ''${authUserPass}`. File will not be included in the nix store unless you specify it as a path `authUserFile = ./myauthfile`'';
-            type = types.nullOr types.str;
+            type = types.nullOr types.path;
           };
 
           authUserPass = mkOption {
