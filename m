From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerc: pass every makeFlags element to make
Date: Sun, 13 Dec 2026 05:12:11 +0000
Message-ID: <601692.patch.7d25f337babe@nixpkgs.nixlore.dev>
In-Reply-To: <601692@nixpkgs.nixlore.dev>
References: <601692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601692/commits/7d25f337babe455a2c9e809efa46ce2757df557a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aerc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ae/aerc/package.nix b/pkgs/by-name/ae/aerc/package.nix
index cdd4bb53f855..476e8b7b3b7d 100644
--- a/pkgs/by-name/ae/aerc/package.nix
+++ b/pkgs/by-name/ae/aerc/package.nix
@@ -62,7 +62,7 @@ buildGoModule (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    make $makeFlags GOFLAGS="$GOFLAGS${lib.optionalString withNotmuch " -tags=notmuch"}" install
+    make "''${makeFlags[@]}" GOFLAGS="$GOFLAGS${lib.optionalString withNotmuch " -tags=notmuch"}" install
     wrapPythonProgramsIn "$out/libexec/" "''${pythonPath[*]}"
 
     runHook postInstall
