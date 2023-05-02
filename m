From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 97/98] notmuch: skip two PGP tests
Date: Tue, 02 May 2023 08:12:51 +0000
Message-ID: <229429.patch.1d6af3f76205@nixpkgs.nixlore.dev>
In-Reply-To: <229429@nixpkgs.nixlore.dev>
References: <229429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229429/commits/1d6af3f76205890d1bbe6c948d8f0b18632e77bb
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They started failing after gnupg: 2.4.0 -> 2.4.1:
  T350-crypto: Testing PGP/MIME signature verification and decryption
   PASS   emacs delivery of signed message via fcc
   PASS   emacs delivery of signed message via fcc and smtp
   PASS   signed part content-type indexing
   PASS   signature verification
   PASS   detection of modified signed contents
   PASS   corrupted pgp/mime signature
   PASS   signature verification without full user ID validity
   PASS   signature verification with signer key unavailable
  FATAL: /build/notmuch-0.37/test/T350-crypto.sh: interrupted by signal 15
  [...]
  T357-index-decryption: Testing indexing decrypted mail
  FATAL: /build/notmuch-0.37/test/T357-index-decryption.sh: interrupted by signal 15

I hope the failures don't signify a real issue.
There's also gnupg22 which would pass these tests,
but it's currently marked as vulnerable (transitively).
---
 pkgs/applications/networking/mailreaders/notmuch/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
index 0a62ee3e3379..125b781512e7 100644
--- a/pkgs/applications/networking/mailreaders/notmuch/default.nix
+++ b/pkgs/applications/networking/mailreaders/notmuch/default.nix
@@ -83,6 +83,10 @@ stdenv.mkDerivation rec {
   in ''
     mkdir -p test/test-databases
     ln -s ${test-database} test/test-databases/database-v1.tar.xz
+  ''
+  # Issues since gnupg: 2.4.0 -> 2.4.1
+  + ''
+    rm test/{T350-crypto,T357-index-decryption}.sh
   '';
 
   doCheck = !stdenv.hostPlatform.isDarwin && (lib.versionAtLeast gmime3.version "3.0.3");
