From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinentry: fix cross
Date: Sat, 08 Apr 2023 19:08:17 +0000
Message-ID: <225327.patch.7261e7544ef1@nixpkgs.nixlore.dev>
In-Reply-To: <225327@nixpkgs.nixlore.dev>
References: <225327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225327/commits/7261e7544ef1104cfa0cf04a9efb2ed553ced27b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When cross-compiling, pinentry's configury needs extra hints about
where to find libassuan and libgpg-error.  Let's provide them.
---
 pkgs/tools/security/pinentry/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
index 54c8685f38eb..baa78521f345 100644
--- a/pkgs/tools/security/pinentry/default.nix
+++ b/pkgs/tools/security/pinentry/default.nix
@@ -62,6 +62,8 @@ pinentryMkDerivation rec {
   ];
 
   configureFlags = [
+    "--with-libgpg-error-prefix=${libgpg-error.dev}"
+    "--with-libassuan-prefix=${libassuan.dev}"
     (lib.enableFeature withLibsecret "libsecret")
   ] ++ (map enableFeaturePinentry (lib.attrNames flavorInfo));
 
