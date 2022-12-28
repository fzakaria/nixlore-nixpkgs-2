From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/environment: fix variables type
Date: Wed, 28 Dec 2022 02:10:15 +0000
Message-ID: <208045.patch.9d7339877a6d@nixpkgs.nixlore.dev>
In-Reply-To: <208045@nixpkgs.nixlore.dev>
References: <208045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208045/commits/9d7339877a6d615fad1a0dd488e9d2dc7197fa63
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/shells-environment.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index d5ec420f3044..bc6583442edf 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -42,7 +42,7 @@ in
         strings.  The latter is concatenated, interspersed with colon
         characters.
       '';
-      type = with types; attrsOf (oneOf [ str path (listOf str) ]);
+      type = with types; attrsOf (oneOf [ (listOf str) str path ]);
       apply = mapAttrs (n: v: if isList v then concatStringsSep ":" v else "${v}");
     };
 
