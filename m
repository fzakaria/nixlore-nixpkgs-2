From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/kresd.package: improve the generated docs
Date: Sat, 24 Apr 2021 07:18:59 +0000
Message-ID: <120493.patch.a4749b11d4ee@nixpkgs.nixlore.dev>
In-Reply-To: <120493@nixpkgs.nixlore.dev>
References: <120493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120493/commits/a4749b11d4eef29b07c33d3036ca7e06a990cb65
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/kresd.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/kresd.nix b/nixos/modules/services/networking/kresd.nix
index 86709874065e..9b94c390e985 100644
--- a/nixos/modules/services/networking/kresd.nix
+++ b/nixos/modules/services/networking/kresd.nix
@@ -57,11 +57,13 @@ in {
       '';
     };
     package = mkOption {
-      default = pkgs.knot-resolver;
       type = types.package;
       description = "
         knot-resolver package to use.
       ";
+      default = pkgs.knot-resolver;
+      defaultText = "pkgs.knot-resolver";
+      example = literalExample "pkgs.knot-resolver.override { extraFeatures = true; }";
     };
     extraConfig = mkOption {
       type = types.lines;
