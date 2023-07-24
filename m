From: "nviets" <nathan.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] finally got rid of the quarto warning by correcting the path to pandoc in the patch file. RMarkdown docs still fail to open
Date: Mon, 24 Jul 2023 23:51:20 +0000
Message-ID: <245269.patch.dd086b0d3ba9@nixpkgs.nixlore.dev>
In-Reply-To: <245269@nixpkgs.nixlore.dev>
References: <245269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245269/commits/dd086b0d3ba9f4d17e89f600b8d1a46664a503fb
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/rstudio/do-not-install-pandoc.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/rstudio/do-not-install-pandoc.patch b/pkgs/applications/editors/rstudio/do-not-install-pandoc.patch
index 1b73ac06d7f9..fde2bdfc011f 100644
--- a/pkgs/applications/editors/rstudio/do-not-install-pandoc.patch
+++ b/pkgs/applications/editors/rstudio/do-not-install-pandoc.patch
@@ -26,7 +26,7 @@
  # - if quarto is not enabled, use pandoc fallback
  if(QUARTO_ENABLED)
 -   set(RSTUDIO_DEPENDENCIES_PANDOC_DIR "${RSTUDIO_DEPENDENCIES_QUARTO_DIR}/bin/tools")
-+   set(RSTUDIO_DEPENDENCIES_PANDOC_DIR "@pandoc@")
++   set(RSTUDIO_DEPENDENCIES_PANDOC_DIR "@pandoc@/bin/pandoc")
  elseif(EXISTS "${RSTUDIO_TOOLS_ROOT}/pandoc/${PANDOC_VERSION}")
     set(RSTUDIO_DEPENDENCIES_PANDOC_DIR "${RSTUDIO_TOOLS_ROOT}/pandoc/${PANDOC_VERSION}")
  else()
