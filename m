From: "Dominique Martinet" <asmadeus@codewreck.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stunnel service: fix servers example
Date: Mon, 28 Sep 2020 12:35:24 +0000
Message-ID: <99003.patch.05eef8051b2c@nixpkgs.nixlore.dev>
In-Reply-To: <99003@nixpkgs.nixlore.dev>
References: <99003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99003/commits/05eef8051b2c129e05973073b6772b2d36db76c1
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

examples incorrectly had 'enable' set, the option is not defined
and reproducing would error out
---
 nixos/modules/services/networking/stunnel.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/networking/stunnel.nix b/nixos/modules/services/networking/stunnel.nix
index ab51bba2f6ac..2720bcf10934 100644
--- a/nixos/modules/services/networking/stunnel.nix
+++ b/nixos/modules/services/networking/stunnel.nix
@@ -129,7 +129,6 @@ in
         type = with types; attrsOf (submodule serverConfig);
         example = {
           fancyWebserver = {
-            enable = true;
             accept = 443;
             connect = 8080;
             cert = "/path/to/pem/file";
