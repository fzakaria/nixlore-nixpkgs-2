From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] pjsip: add pjsua2 python test
Date: Sun, 12 Mar 2023 19:41:30 +0000
Message-ID: <220884.patch.d7e99b8e296d@nixpkgs.nixlore.dev>
In-Reply-To: <220884@nixpkgs.nixlore.dev>
References: <220884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220884/commits/d7e99b8e296d236ec335cbeb4092b2a35d9164c8
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/pjsip/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/networking/pjsip/default.nix b/pkgs/applications/networking/pjsip/default.nix
index a95590b4ca17..9e7003ce1167 100644
--- a/pkgs/applications/networking/pjsip/default.nix
+++ b/pkgs/applications/networking/pjsip/default.nix
@@ -12,6 +12,8 @@
 , Security
 , python3
 , pythonSupport ? true
+, pjsip
+, runCommand
 }:
 
 stdenv.mkDerivation rec {
@@ -81,6 +83,10 @@ stdenv.mkDerivation rec {
   # We need the libgcc_s.so.1 loadable (for pthread_cancel to work)
   dontPatchELF = true;
 
+  passthru.tests.python-pjsua2 = runCommand "python-pjsua2" { } ''
+    ${python3.withPackages (pkgs: [ pkgs.pjsua2 ])}/bin/python -c "import pjsua2" > $out
+  '';
+
   meta = with lib; {
     description = "A multimedia communication library written in C, implementing standard based protocols such as SIP, SDP, RTP, STUN, TURN, and ICE";
     homepage = "https://pjsip.org/";
