From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnupg22: fix reproducibility issue by applying a debian patch
Date: Sun, 26 Jul 2020 20:26:13 +0000
Message-ID: <93937.patch.fce6cd13d1e9@nixpkgs.nixlore.dev>
In-Reply-To: <93937@nixpkgs.nixlore.dev>
References: <93937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93937/commits/fce6cd13d1e9797984199c4c93acb74dd8650d28
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gnupg/22.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/security/gnupg/22.nix b/pkgs/tools/security/gnupg/22.nix
index 7c095cffa311..ef10ccd6a375 100644
--- a/pkgs/tools/security/gnupg/22.nix
+++ b/pkgs/tools/security/gnupg/22.nix
@@ -36,6 +36,11 @@ stdenv.mkDerivation rec {
     ./tests-add-test-cases-for-import-without-uid.patch
     ./allow-import-of-previously-known-keys-even-without-UI.patch
     ./accept-subkeys-with-a-good-revocation-but-no-self-sig.patch
+    # fix reproducibility issue
+    (fetchpatch {
+      url = "https://salsa.debian.org/debian/gnupg2/-/raw/debian/${version}-1/debian/patches/debian-packaging/avoid-regenerating-defsincdate-use-shipped-file.patch";
+      sha256 = "1vrw8imz1sl9yzqa0n2v0fbfxvq2fj3sk9bikgda4r1xqajqw812";
+    })
   ];
   postPatch = ''
     sed -i 's,hkps://hkps.pool.sks-keyservers.net,hkps://keys.openpgp.org,g' \
