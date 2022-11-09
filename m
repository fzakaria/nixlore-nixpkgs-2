From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.tophat not working
Date: Wed, 09 Nov 2022 21:35:42 +0000
Message-ID: <194524.c1309405302@nixpkgs.nixlore.dev>
In-Reply-To: <194524@nixpkgs.nixlore.dev>
References: <194524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194524#issuecomment-1309405302
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The already packaged extension system-monitor also uses Gtop, so looking at that might be a good point to start. In the patches that we apply, I see

```diff
diff --git a/system-monitor@paradoxxx.zero.gmail.com/extension.js b/system-monitor@paradoxxx.zero.gmail.com/extension.js
index de5e3d7..2d7824d 100644
--- a/system-monitor@paradoxxx.zero.gmail.com/extension.js
+++ b/system-monitor@paradoxxx.zero.gmail.com/extension.js
@@ -18,6 +18,9 @@
 
 // Author: Florian Mounier aka paradoxxxzero
 
+imports.gi.GIRepository.Repository.prepend_search_path('@gtop_path@');
```
