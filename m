From: "osama-re" <osama-re@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zathura` fails to build
Date: Sat, 20 Aug 2022 16:57:29 +0000
Message-ID: <187305.c1221366725@nixpkgs.nixlore.dev>
In-Reply-To: <187305@nixpkgs.nixlore.dev>
References: <187305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187305#issuecomment-1221366725
X-GitHub-Login: osama-re
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is caused by a change in the arguments of ```fz_search_stext_page```.

The change was introduced in this [mupdf commit](http://git.ghostscript.com/?p=mupdf.git;a=commit;h=2a951a4a53746b760ebd2ffd3b3bbcae30d99b28).

This patch solves the issue:
``` diff
From 5a5bb2634812f4c0530f5688a06269aaa4cd11dd Mon Sep 17 00:00:00 2001
From: Osama Rebach <osamarebach@gmail.com>
Date: Fri, 19 Aug 2022 13:39:49 +0100
Subject: [PATCH] fix fz_search_stext_page

---
 zathura-pdf-mupdf/search.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/zathura-pdf-mupdf/search.c b/zathura-pdf-mupdf/search.c
index f84dea0..419e5f4 100644
--- a/zathura-pdf-mupdf/search.c
+++ b/zathura-pdf-mupdf/search.c
@@ -41,7 +41,7 @@ pdf_page_search_text(zathura_page_t* page, void* data, const char* text, zathura
 
   fz_quad* hit_bbox = fz_malloc_array(mupdf_page->ctx, N_SEARCH_RESULTS, fz_quad);
   int num_results = fz_search_stext_page(mupdf_page->ctx, mupdf_page->text,
-      text, hit_bbox, N_SEARCH_RESULTS);
+      text, NULL, hit_bbox, N_SEARCH_RESULTS);
 
   fz_rect r;
   for (int i = 0; i < num_results; i++) {
-- 
2.37.1

```
