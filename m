From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mutt: Backport patch for possible machine-in-the-middle response injection attack
Date: Sat, 20 Jun 2020 22:04:29 +0000
Message-ID: <91197.patch.364f4d1a9b3e@nixpkgs.nixlore.dev>
In-Reply-To: <91197@nixpkgs.nixlore.dev>
References: <91197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91197/commits/364f4d1a9b3e18817a15bd58905d18791e75fc83
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch backports the patch which was applied in mutt release 1.14.4.
From the release notes:

    This is an important bug-fix release. It fixes a possible
    machine-in-the-middle response injection attack when using STARTTLS
    with IMAP, POP3, and SMTP.

This patch applies the fix unmodified.

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../applications/networking/mailreaders/mutt/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/networking/mailreaders/mutt/default.nix b/pkgs/applications/networking/mailreaders/mutt/default.nix
index cf00c40684f7..0409876b7e5e 100644
--- a/pkgs/applications/networking/mailreaders/mutt/default.nix
+++ b/pkgs/applications/networking/mailreaders/mutt/default.nix
@@ -40,6 +40,15 @@ stdenv.mkDerivation rec {
       url = "https://github.com/muttmua/mutt/commit/3e88866dc60b5fa6aaba6fd7c1710c12c1c3cd01.patch";
       sha256 = "1md4krh76kjbg6nkyvbpjn6iz17c7m7xvdj6gjvjr7akqjhfw48h";
     })
+
+    # Patch for security issue released in 1.14.4, see
+    # https://marc.info/?l=mutt-users&m=159252929418100&w=2
+    # and
+    # https://marc.info/?l=mutt-users&m=159268982901013&w=2
+    (fetchpatch {
+      url = "https://github.com/muttmua/mutt/commit/dc909119b3433a84290f0095c0f43a23b98b3748.patch";
+      sha256 = "sha256:1qqbl9qd2k1bn6qa5gssb6kqhw275hp2wrz7yhqrp9ijx3nzy281";
+    })
   ] ++ optional smimeSupport (fetchpatch {
     url = "https://salsa.debian.org/mutt-team/mutt/raw/debian/1.10.1-2/debian/patches/misc/smime.rc.patch";
     sha256 = "0b4i00chvx6zj9pcb06x2jysmrcb2znn831lcy32cgfds6gr3nsi";
