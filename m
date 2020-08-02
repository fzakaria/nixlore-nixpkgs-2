From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pjsip: split outputs to reduce closure
Date: Sun, 02 Aug 2020 16:03:09 +0000
Message-ID: <94560.patch.98592017c0a6@nixpkgs.nixlore.dev>
In-Reply-To: <94560@nixpkgs.nixlore.dev>
References: <94560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94560/commits/98592017c0a602743f338737835f8804fe72df1f
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/pjsip/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/networking/pjsip/default.nix b/pkgs/applications/networking/pjsip/default.nix
index 7319dd4a44fa..22aca22d6564 100644
--- a/pkgs/applications/networking/pjsip/default.nix
+++ b/pkgs/applications/networking/pjsip/default.nix
@@ -36,6 +36,11 @@ stdenv.mkDerivation rec {
   # We need the libgcc_s.so.1 loadable (for pthread_cancel to work)
   dontPatchELF = true;
 
+  # Most outputs retain reference to gcc - due to the samples at /share and due
+  # to $out/bin/pjsip. Splitting the outputs reduces closure for most usages of
+  # this derivation - as a library.
+  outputs = [ "out" "lib" "dev" ];
+
   meta = with stdenv.lib; {
     description = "A multimedia communication library written in C, implementing standard based protocols such as SIP, SDP, RTP, STUN, TURN, and ICE";
     homepage = "https://pjsip.org/";
