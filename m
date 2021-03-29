From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Mon, 29 Mar 2021 21:07:16 +0000
Message-ID: <112928.c809714907@nixpkgs.nixlore.dev>
In-Reply-To: <112928@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-809714907
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try a build with a patch like:
```
diff --git a/Makefile.in b/Makefile.in
index 36e369df6e7..67b0a56070d 100644
--- a/Makefile.in
+++ b/Makefile.in
@@ -57699,8 +57699,8 @@ stagetrain-bubble:: stageprofile-bubble
        if test -f stagetrain-lean || test -f stageprofile-lean ; then \
          echo Skipping rebuild of stagetrain; \
        else \
-         $(MAKE) stagetrain-start; \
-         $(MAKE) $(RECURSE_FLAGS_TO_PASS) all-stagetrain; \
+         $(MAKE) -j1 stagetrain-start; \
+         $(MAKE) -j1 $(RECURSE_FLAGS_TO_PASS) all-stagetrain; \
        fi

 .PHONY: all-stagetrain clean-stagetrain
```
