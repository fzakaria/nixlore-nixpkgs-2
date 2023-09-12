From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] oops
Date: Tue, 12 Sep 2023 18:29:58 +0000
Message-ID: <254801.patch.4657a08b3884@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/4657a08b38845c893a863c26c95b9a915e52b414
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/getty.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/freebsd/getty.nix b/pkgs/os-specific/bsd/freebsd/getty.nix
index 2cba7dec7300..690b21fe3cb1 100644
--- a/pkgs/os-specific/bsd/freebsd/getty.nix
+++ b/pkgs/os-specific/bsd/freebsd/getty.nix
@@ -3,7 +3,7 @@ mkDerivation {
   path = "libexec/getty";
 
   postPatch = ''
-    sed -E -i -e "s|/usr/bin/login|${if useWrappedLogin then "/run/wrapped/bin/login" else "${login}/bin/login"}|g" $BSDSRCDIR/libexec/getty/*.h
+    sed -E -i -e "s|/usr/bin/login|${if useWrappedLogin then "/run/wrappers/bin/login" else "${login}/bin/login"}|g" $BSDSRCDIR/libexec/getty/*.h
   '';
 
   preBuild = lib.optionalString stdenv.cc.isClang ''
