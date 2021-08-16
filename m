From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] emacsPackages.rect-mark: deprecate phases and use pname&version
Date: Mon, 16 Aug 2021 19:45:42 +0000
Message-ID: <134350.patch.fa8244e90efc@nixpkgs.nixlore.dev>
In-Reply-To: <134350@nixpkgs.nixlore.dev>
References: <134350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134350/commits/fa8244e90efc8240216ce4610795214c39fc60d4
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/rect-mark/default.nix     | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/rect-mark/default.nix b/pkgs/applications/editors/emacs/elisp-packages/rect-mark/default.nix
index 1275c51b99e3..2214b1448d30 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/rect-mark/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/rect-mark/default.nix
@@ -1,14 +1,15 @@
 { lib, stdenv, fetchurl, emacs }:
 
 stdenv.mkDerivation {
-  name = "rect-mark-1.4";
+  pname = "rect-mark";
+  version = "1.4";
 
   src = fetchurl {
     url = "http://emacswiki.org/emacs/download/rect-mark.el";
     sha256 = "0pyyg53z9irh5jdfvh2qp4pm8qrml9r7lh42wfmdw6c7f56qryh8";
   };
 
-  phases = [ "buildPhase" "installPhase"];
+  dontUnpack = true;
 
   buildInputs = [ emacs ];
 
@@ -18,8 +19,10 @@ stdenv.mkDerivation {
   '';
 
   installPhase = ''
+    runHook preInstall
     install -d $out/share/emacs/site-lisp
     install rect-mark.el* $out/share/emacs/site-lisp
+    runHook postInstall
   '';
 
   meta = {
