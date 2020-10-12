From: "dudebout" <dudebout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Melpa json points at non existent file for clang-format
Date: Mon, 12 Oct 2020 00:59:28 +0000
Message-ID: <100284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100284
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The entry for the `clang-format` emacs package in [recipes-archive-melpa.json](https://raw.githubusercontent.com/NixOS/nixpkgs/master/pkgs/applications/editors/emacs-modes/recipes-archive-melpa.json) is pointing at a non-existent version of the code.

Here is the entry on master:
```
 {
  "ename": "clang-format",
  "commit": "be27e728327016b819535ef8cae10020e5a07c2e",
  "sha256": "0v8nvgjadzmsz088q6cgli5s99z45bz9qb508qln1yips42zn258",
  "fetcher": "github",
  "repo": "emacsmirror/clang-format",
  "unstable": {
   "version": [
    20191121,
    1708
   ],
   "deps": [
    "cl-lib"
   ],
   "commit": "2d6a4526a2518b7c0059a8a0dfee156e90a49369",
   "sha256": "1l64r9rr59g26mlph6r8pkn8vzadmh3mh8gvv398kz8skayfa55f"
  }
 },
```

The [current melpa version for clang-format](https://melpa.org/#/clang-format) is 20191106.950. That version is older than the version listed in nixpkgs It looks like for a while there was a newer version on melpa, which was then pulled down and this is the version that is in nixpkgs.

Given that the [latest update to the recipe JSON file](https://github.com/NixOS/nixpkgs/commit/462ddc56a5de33ecb5fd42c27cd37abdfc318edb) was done by @Mic92 on August 19 2020, I'm guessing the version was pulled down some time after August 19.

I ran the `update-melpa` script and got the following diff, which seems to confirm my findings:
```
@@ -10928,13 +11150,13 @@
   "repo": "emacsmirror/clang-format",
   "unstable": {
    "version": [
-    20191121,
-    1708
+    20191106,
+    950
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "2d6a4526a2518b7c0059a8a0dfee156e90a49369",
+   "commit": "e48ff8ae18dc7ab6118c1f6752deb48cb1fc83ac",
    "sha256": "1l64r9rr59g26mlph6r8pkn8vzadmh3mh8gvv398kz8skayfa55f"
   }
  },
```

I am guessing that most users of that package built it between August 19 and the time the version was pulled from github which is why this was not noticed until now.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100284
