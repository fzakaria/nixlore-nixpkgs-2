From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.cffi: fix darwin patch
Date: Tue, 03 Oct 2023 12:00:16 +0000
Message-ID: <258785.patch.3331633e77b2@nixpkgs.nixlore.dev>
In-Reply-To: <258785@nixpkgs.nixlore.dev>
References: <258785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258785/commits/3331633e77b257692dbf7f7460d76f1f16f14eef
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cffi/darwin-use-libffi-closures.diff       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cffi/darwin-use-libffi-closures.diff b/pkgs/development/python-modules/cffi/darwin-use-libffi-closures.diff
index c48c8090dd46..487c661fdf67 100644
--- a/pkgs/development/python-modules/cffi/darwin-use-libffi-closures.diff
+++ b/pkgs/development/python-modules/cffi/darwin-use-libffi-closures.diff
@@ -1,6 +1,6 @@
 diff -r bac92fcfe4d7 c/_cffi_backend.c
---- a/c/_cffi_backend.c	Mon Jul 18 15:58:34 2022 +0200
-+++ b/c/_cffi_backend.c	Sat Aug 20 12:38:31 2022 -0700
+--- a/src/c/_cffi_backend.c	Mon Jul 18 15:58:34 2022 +0200
++++ b/src/c/_cffi_backend.c	Sat Aug 20 12:38:31 2022 -0700
 @@ -96,7 +96,7 @@
  # define CFFI_CHECK_FFI_PREP_CIF_VAR 0
  # define CFFI_CHECK_FFI_PREP_CIF_VAR_MAYBE 0
