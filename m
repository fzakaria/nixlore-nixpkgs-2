From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: archivy fails to run
Date: Sat, 17 Jul 2021 17:33:41 +0000
Message-ID: <130460.c881932075@nixpkgs.nixlore.dev>
In-Reply-To: <130460@nixpkgs.nixlore.dev>
References: <130460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130460#issuecomment-881932075
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/applications/misc/archivy/default.nix b/pkgs/applications/misc/archivy/default.nix
index 0a89e4f4765..728081dd573 100644
--- a/pkgs/applications/misc/archivy/default.nix
+++ b/pkgs/applications/misc/archivy/default.nix
@@ -13,6 +13,7 @@
 , python-dotenv
 , python-frontmatter
 , requests
+, setuptools
 , tinydb
 , validators
 , werkzeug
@@ -57,6 +58,7 @@ buildPythonApplication rec {
     python-dotenv
     python-frontmatter
     requests
+    setuptools
     tinydb
     validators
     werkzeug
```
fixes that, but then you will be running into
```pytb
❯ ./result/bin/archivy
Traceback (most recent call last):
  File "/nix/store/x7xqy37dg1pagmflsn2hgaz054z89s7a-archivy-1.4.0/bin/.archivy-wrapped", line 6, in <module>
    from archivy.cli import cli
  File "/nix/store/x7xqy37dg1pagmflsn2hgaz054z89s7a-archivy-1.4.0/lib/python3.8/site-packages/archivy/__init__.py", line 89, in <module>
    app.jinja_options["extensions"].append("jinja2.ext.do")
KeyError: 'extensions'
```
@siraben
