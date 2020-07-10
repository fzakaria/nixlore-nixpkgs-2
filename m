From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trojita: apply patch for CVE-2020-15047
Date: Fri, 10 Jul 2020 18:45:24 +0000
Message-ID: <92890.patch.5fe4954ffbde@nixpkgs.nixlore.dev>
In-Reply-To: <92890@nixpkgs.nixlore.dev>
References: <92890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92890/commits/5fe4954ffbde313ae5541b2854481f531176179d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/trojita/default.nix           | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/networking/mailreaders/trojita/default.nix b/pkgs/applications/networking/mailreaders/trojita/default.nix
index f383018e2537..72a95a416598 100644
--- a/pkgs/applications/networking/mailreaders/trojita/default.nix
+++ b/pkgs/applications/networking/mailreaders/trojita/default.nix
@@ -1,6 +1,7 @@
 { akonadi-contacts
 , cmake
 , fetchgit
+, fetchpatch
 , gnupg
 , gpgme
 , kcontacts
@@ -27,6 +28,14 @@ mkDerivation rec {
     sha256 = "0xpxq5bzqaa68lkz90wima5q2m0mdcn0rvnigb66lylb4n20mnql";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2020-15047.patch";
+      url = "https://invent.kde.org/pim/trojita/-/commit/77ddd5d44f2bf4155d0c9b6f7d05f01713b32d5d.diff";
+      sha256 = "1pjmy5yvca8sm3nn5p4fxrhhpn6srnfa36fyfspvbfaxpn1n1n1l";
+    })
+  ];
+
   buildInputs = [
     akonadi-contacts
     gpgme
