From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] libreoffice: improve nixpkgs' README update instructions
Date: Thu, 28 Sep 2023 16:12:47 +0000
Message-ID: <257853.patch.2f0538972869@nixpkgs.nixlore.dev>
In-Reply-To: <257853@nixpkgs.nixlore.dev>
References: <257853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257853/commits/2f05389728698922d0bcc2d9c11163b36a2e4e19
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/libreoffice/README.md | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/office/libreoffice/README.md b/pkgs/applications/office/libreoffice/README.md
index a084572d2177..ffad72092805 100644
--- a/pkgs/applications/office/libreoffice/README.md
+++ b/pkgs/applications/office/libreoffice/README.md
@@ -1,9 +1,19 @@
 LibreOffice
 ===========
 
-To generate `src-$VARIANT/download.nix`, i.e. list of additional sources that
-the libreoffice build process needs to download:
+Here are instructions how to update libreoffice. In the below commands and
+instructions, $VARIANT is either `still` or `fresh`.
 
-    nix-shell gen-shell.nix --argstr variant VARIANT --run generate
+1. Update the necessary version parts in `src-$VARIANT/primary.nix`.
+2. Run the following command:
 
-Where VARIANT is either `still` or `fresh`.
+```bash
+nix-shell gen-shell.nix --argstr variant VARIANT --run generate
+```
+
+3. It will fail initially, due to hash mismatch in the main `src` attribute.
+   Fix the hash according to the failure.
+4. Run the command from step 2 again, now it will take a while.
+5. Zero-out the hashes of the translations and help attributes in
+   `src-$VARIANT/primary.nix`.
+6. Update the hashes above by building `libreoffice-$VARIANT`.
