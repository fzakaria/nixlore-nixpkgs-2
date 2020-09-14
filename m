From: "uosis" <uosisl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] GnuPG: add scdaemon shared access patch
Date: Mon, 14 Sep 2020 05:18:09 +0000
Message-ID: <97951.patch.c7baca80d6c2@nixpkgs.nixlore.dev>
In-Reply-To: <97951@nixpkgs.nixlore.dev>
References: <97951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97951/commits/c7baca80d6c2a692336222b370d94829f26a1205
X-GitHub-Login: uosis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gnupg/22.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/tools/security/gnupg/22.nix b/pkgs/tools/security/gnupg/22.nix
index 48271a2f5bcb..b3fc07a40df0 100644
--- a/pkgs/tools/security/gnupg/22.nix
+++ b/pkgs/tools/security/gnupg/22.nix
@@ -36,6 +36,18 @@ stdenv.mkDerivation rec {
     ./tests-add-test-cases-for-import-without-uid.patch
     ./allow-import-of-previously-known-keys-even-without-UI.patch
     ./accept-subkeys-with-a-good-revocation-but-no-self-sig.patch
+
+    /* Add option to enable scdaemon shared-access to smartcard
+
+    See here for detailed description of the issue: https://wiki.archlinux.org/index.php/GnuPG#Shared_access_with_pcscd
+    Upstream GnuPG issue, closed as wontfix: https://dev.gnupg.org/T3267
+    GPGTools issue where this patch was created: https://gpgtools.lighthouseapp.com/projects/66001/tickets/690-add-support-to-scdaemon-for-shared-access-mode
+    */
+    (fetchpatch {
+      name = "scdaemon_shared-access.patch";
+      url = "https://raw.githubusercontent.com/GPGTools/MacGPG2/7f6df478aea90e25816f53b441a40993823c0973/patches/gnupg/scdaemon_shared-access.patch";
+      sha256 = "1b34ac03cp0q92rl9n6vihz9amb5lp473qwhmkcwh9bfbi2vxrls";
+    })
   ];
   postPatch = ''
     sed -i 's,hkps://hkps.pool.sks-keyservers.net,hkps://keys.openpgp.org,g' configure doc/dirmngr.texi doc/gnupg.info-1
