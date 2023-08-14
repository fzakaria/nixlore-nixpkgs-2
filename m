From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma-pass: Fix fetch tag
Date: Mon, 14 Aug 2023 11:21:22 +0000
Message-ID: <249096.patch.e6653c7a1e7e@nixpkgs.nixlore.dev>
In-Reply-To: <249096@nixpkgs.nixlore.dev>
References: <249096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249096/commits/e6653c7a1e7ed8846ac5e3ceeb964366fddcb919
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: 70e9e2cd8132bb8b80ff82867f021ac76165010e ("plasma-pass: 1.2.0 -> 1.2.1")
Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/tools/security/plasma-pass/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/tools/security/plasma-pass/default.nix b/pkgs/tools/security/plasma-pass/default.nix
index f47cd69d43dd..da276aef50da 100644
--- a/pkgs/tools/security/plasma-pass/default.nix
+++ b/pkgs/tools/security/plasma-pass/default.nix
@@ -15,12 +15,7 @@ mkDerivation rec {
     owner = "plasma";
     repo = "plasma-pass";
     sha256 = "sha256-lCNskOXkSIcMPcMnTWE37sDCXfmtP0FhyMzxeF6L0iU=";
-
-    # So the tag is actually "v0.2.1" but the released version is later than
-    # 1.2.0 and the "release" on the gitlab page also says "1.2.1".
-    # I guess they just messed up the tag subject and description.
-    # Maintainer of plasma-pass was notified about this 2023-08-13
-    rev = "v0.2.1";
+    rev = "v${version}";
   };
 
   buildInputs  = [
