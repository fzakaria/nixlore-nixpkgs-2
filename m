From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.fonttools: avoid deprecation warnings from fontTools.misc.py23
Date: Tue, 21 Dec 2021 11:46:29 +0000
Message-ID: <151415.c998712962@nixpkgs.nixlore.dev>
In-Reply-To: <151415@nixpkgs.nixlore.dev>
References: <151415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151415#issuecomment-998712962
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann It's just three Sage tests (`src/doc/en/prep/Advanced-2DPlotting.rst`, `src/sage/plot/disk.py`, `src/sage/plot/text.py`) and I can change them to ignore the deprecation warning. But all Sage does is use [Matplotlib's savefig](https://matplotlib.org/stable/api/_as_gen/matplotlib.pyplot.savefig.html) to save a PDF file. All Matplotlib then does is import `fontTools.subset` ([source](https://fonttools.readthedocs.io/en/latest/_modules/fontTools/subset.html#main)), which imports `fontTools.ttLib.ttFont` ([docs](https://fonttools.readthedocs.io/en/latest/ttLib/index.html)), which seems like an important fontTools module. That suffices to cause a deprecation warning from an internal fonttools module (`fontTools.misc.py23`), so I believe many fonttools consumers will see DeprecationWarnings even if they're only using non-deprecated APIs due to a minor oversight with fonttools 4.26.2; it's just that Sage might be the only testsuite that verifies its stdout this precisely. Would you be OK with applying this patch instead?

```patch
diff --git a/Lib/fontTools/misc/py23.py b/Lib/fontTools/misc/py23.py
index 25a4cdb6..3e503dfb 100644
--- a/Lib/fontTools/misc/py23.py
+++ b/Lib/fontTools/misc/py23.py
@@ -8,12 +8,6 @@ from io import BytesIO
 from io import StringIO as UnicodeIO
 from types import SimpleNamespace
 
-warnings.warn(
-    "The py23 module has been deprecated and will be removed in a future release. "
-    "Please update your code.",
-    DeprecationWarning,
-)
-
 __all__ = [
     "basestring",
     "bytechr",

```
https://github.com/fonttools/fonttools/pull/2400 moves a bunch of methods from `fonttools.misc.py23` to `fonttools.misc.textTools` and use them instead, so the methods are just currently misplaced.
