From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python310Packages.flask-limiter
Date: Wed, 23 Aug 2023 17:52:34 +0000
Message-ID: <250994.c1690389297@nixpkgs.nixlore.dev>
In-Reply-To: <250994@nixpkgs.nixlore.dev>
References: <250994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250994#issuecomment-1690389297
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Turns out there was just `stable` removed from the `git_refnames`:

```
diff -Naurd /tmp/y/flask-limiter/flask_limiter/_version.py /tmp/x/flask-limiter-3.3.1/flask_limiter/_version.py
--- /tmp/y/flask-limiter/flask_limiter/_version.py	2023-08-23 19:06:07.000000000 +0200
+++ /tmp/x/flask-limiter-3.3.1/flask_limiter/_version.py	2023-05-04 01:44:55.000000000 +0200
@@ -24,7 +24,7 @@
     # setup.py/versioneer.py will grep for the variable names, so they must
     # each be defined on a line of their own. _version.py will just call
     # get_keywords().
-    git_refnames = " (tag: 3.3.1, stable)"
+    git_refnames = " (tag: 3.3.1)"
     git_full = "b2f27ce0c7a12acc710254ab2d587cf106c01fc8"
     git_date = "2023-05-03 16:44:55 -0700"
     keywords = {"refnames": git_refnames, "full": git_full, "date": git_date}
```

I'd suggest to just bump the hash to reflect the file as it's now served by Github.
