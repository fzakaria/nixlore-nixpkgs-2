From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] pjsip: use interpreter attribute
Date: Sun, 12 Mar 2023 19:41:36 +0000
Message-ID: <220884.patch.e976229c7f29@nixpkgs.nixlore.dev>
In-Reply-To: <220884@nixpkgs.nixlore.dev>
References: <220884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220884/commits/e976229c7f299de8f694e6ebf01f3a0312cb6d89
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/pjsip/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/pjsip/default.nix b/pkgs/applications/networking/pjsip/default.nix
index 8b114e0015c3..668089f0d13f 100644
--- a/pkgs/applications/networking/pjsip/default.nix
+++ b/pkgs/applications/networking/pjsip/default.nix
@@ -102,7 +102,7 @@ stdenv.mkDerivation rec {
   dontPatchELF = true;
 
   passthru.tests.python-pjsua2 = runCommand "python-pjsua2" { } ''
-    ${python3.withPackages (pkgs: [ pkgs.pjsua2 ])}/bin/python -c "import pjsua2" > $out
+    ${(python3.withPackages (pkgs: [ pkgs.pjsua2 ])).interpreter} -c "import pjsua2" > $out
   '';
 
   meta = with lib; {
