From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] types: explicitly state unique options are expected to be unique
Date: Thu, 09 Feb 2023 07:41:17 +0000
Message-ID: <215455.patch.b3cc29c288b6@nixpkgs.nixlore.dev>
In-Reply-To: <215455@nixpkgs.nixlore.dev>
References: <215455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215455/commits/b3cc29c288b6ac5e2fa71477cabb2d088f568001
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/options.nix b/lib/options.nix
index d14d209a8347..22eb6c2eeb1d 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -184,7 +184,7 @@ rec {
     if length defs == 1
     then (head defs).value
     else assert length defs > 1;
-      throw "The option `${showOption loc}' is defined multiple times.\n${message}\nDefinition values:${showDefs defs}";
+      throw "The option `${showOption loc}' is defined multiple times while it's expected to be unique.\n${message}\nDefinition values:${showDefs defs}";
 
   /* "Merge" option definitions by checking that they all have the same value. */
   mergeEqualOption = loc: defs:
