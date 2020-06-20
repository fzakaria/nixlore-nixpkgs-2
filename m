From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: beets: no longer builds
Date: Sat, 20 Jun 2020 20:20:19 +0000
Message-ID: <91190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91190
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The beets package no longer builds. I suspect this was caused by some Python dependency bump (cc. @jonringer @FRidh) but I'm not sure which

**To Reproduce**
Steps to reproduce the behavior:
1. `nix build -f. -L beets`

**Expected behavior**
For beets to build, like it had before

**Screenshots**
```
beets> ======================================================================
beets> ERROR: test_config_include_paths_false (test.test_web.WebPluginTest)
beets> ----------------------------------------------------------------------
beets> Traceback (most recent call last):
beets> File "/build/source/test/test_web.py", line 45, in test_config_include_paths_false
beets> response = self.client.get('/item/1')
beets> File "/nix/store/2yp5874nib71k55984nsac0hdpbbfh7d-python3.8-Werkzeug-1.0.1/lib/python3.8/site-packages/werkzeug/test.py", line 1006, in get
beets> return self.open(*args, **kw)
beets> File "/nix/store/rcync2hhpzaw3zjg9lzx3pymhgxsrfbk-python3.8-Flask-1.1.2/lib/python3.8/site-packages/flask/testing.py", line 222, in open
beets> return Client.open(
beets> File "/nix/store/2yp5874nib71k55984nsac0hdpbbfh7d-python3.8-Werkzeug-1.0.1/lib/python3.8/site-packages/werkzeug/test.py", line 970, in open
beets> response = self.run_wsgi_app(environ.copy(), buffered=buffered)
beets> File "/nix/store/2yp5874nib71k55984nsac0hdpbbfh7d-python3.8-Werkzeug-1.0.1/lib/python3.8/site-packages/werkzeug/test.py", line 861, in run_wsgi_app
beets> rv = run_wsgi_app(self.application, environ, buffered=buffered)
beets> File "/nix/store/2yp5874nib71k55984nsac0hdpbbfh7d-python3.8-Werkzeug-1.0.1/lib/python3.8/site-packages/werkzeug/test.py", line 1096, in run_wsgi_app
beets> app_rv = app(environ, start_response)
beets> File "/nix/store/rcync2hhpzaw3zjg9lzx3pymhgxsrfbk-python3.8-Flask-1.1.2/lib/python3.8/site-packages/flask/app.py", line 2464, in __call__
beets> return self.wsgi_app(environ, start_response)
beets> File "/nix/store/rcync2hhpzaw3zjg9lzx3pymhgxsrfbk-python3.8-Flask-1.1.2/lib/python3.8/site-packages/flask/app.py", line 2450, in wsgi_app
beets> response = self.handle_exception(e)
beets> File "/nix/store/rcync2hhpzaw3zjg9lzx3pymhgxsrfbk-python3.8-Flask-1.1.2/lib/python3.8/site-packages/flask/app.py", line 1867, in handle_exception
beets> reraise(exc_type, exc_value, tb)
beets> File "/nix/store/rcync2hhpzaw3zjg9lzx3pymhgxsrfbk-python3.8-Flask-1.1.2/lib/python3.8/site-packages/flask/_compat.py", line 39, in reraise
beets> raise value
beets> File "/nix/store/rcync2hhpzaw3zjg9lzx3pymhgxsrfbk-python3.8-Flask-1.1.2/lib/python3.8/site-packages/flask/app.py", line 2446, in wsgi_app
beets> ctx.push()
beets> File "/nix/store/rcync2hhpzaw3zjg9lzx3pymhgxsrfbk-python3.8-Flask-1.1.2/lib/python3.8/site-packages/flask/ctx.py", line 396, in push
beets> self.match_request()
beets> File "/nix/store/rcync2hhpzaw3zjg9lzx3pymhgxsrfbk-python3.8-Flask-1.1.2/lib/python3.8/site-packages/flask/ctx.py", line 350, in match_request
beets> result = self.url_adapter.match(return_rule=True)
beets> File "/nix/store/2yp5874nib71k55984nsac0hdpbbfh7d-python3.8-Werkzeug-1.0.1/lib/python3.8/site-packages/werkzeug/routing.py", line 1873, in match
beets> rv = rule.match(path, method)
beets> File "/nix/store/2yp5874nib71k55984nsac0hdpbbfh7d-python3.8-Werkzeug-1.0.1/lib/python3.8/site-packages/werkzeug/routing.py", line 902, in match
beets> new_path = "|".join(self.build(result, False))
beets> File "/nix/store/2yp5874nib71k55984nsac0hdpbbfh7d-python3.8-Werkzeug-1.0.1/lib/python3.8/site-packages/werkzeug/routing.py", line 1040, in build
beets> return self._build(**values)
beets> File "<werkzeug routing>", line 1, in <builder:'/item/<idlist:ids>'>
beets> File "/build/source/beetsplug/web/__init__.py", line 172, in to_url
beets> return ','.join(value)
beets> TypeError: sequence item 0: expected str instance, int found
beets> -------------------- >> begin captured logging << --------------------                                                                                                                                                                                                           [297/4479]
beets> beets: DEBUG: Sending event: database_change
beets> beets: DEBUG: Sending event: database_change
beets> beets: DEBUG: Sending event: database_change
beets> beets: DEBUG: Sending event: item_removed
beets> beets: DEBUG: Sending event: database_change
beets> beets: DEBUG: Sending event: database_change
beets> beets: DEBUG: Sending event: database_change
beets> beets: DEBUG: Sending event: database_change
beets> beets: DEBUG: Sending event: database_change
beets> beets: DEBUG: Sending event: database_change
beets> beets: DEBUG: Sending event: database_change
beets> beets: DEBUG: Sending event: database_change
beets> --------------------- >> end captured logging << ---------------------
beets> ======================================================================
beets> ERROR: test_config_include_paths_true (test.test_web.WebPluginTest)
beets> ----------------------------------------------------------------------
beets> Traceback (most recent call last):
beets> File "/build/source/test/test_web.py", line 37, in test_config_include_paths_true
beets> response = self.client.get('/item/1')
beets> File "/nix/store/2yp5874nib71k55984nsac0hdpbbfh7d-python3.8-Werkzeug-1.0.1/lib/python3.8/site-packages/werkzeug/test.py", line 1006, in get
beets> return self.open(*args, **kw)
beets> File "/nix/store/rcync2hhpzaw3zjg9lzx3pymhgxsrfbk-python3.8-Flask-1.1.2/lib/python3.8/site-packages/flask/testing.py", line 222, in open
beets> return Client.open(
beets> File "/nix/store/2yp5874nib71k55984nsac0hdpbbfh7d-python3.8-Werkzeug-1.0.1/lib/python3.8/site-packages/werkzeug/test.py", line 970, in open
beets> response = self.run_wsgi_app(environ.copy(), buffered=buffered)
beets> File "/nix/store/2yp5874nib71k55984nsac0hdpbbfh7d-python3.8-Werkzeug-1.0.1/lib/python3.8/site-packages/werkzeug/test.py", line 861, in run_wsgi_app
beets> rv = run_wsgi_app(self.application, environ, buffered=buffered)
beets> File "/nix/store/2yp5874nib71k55984nsac0hdpbbfh7d-python3.8-Werkzeug-1.0.1/lib/python3.8/site-packages/werkzeug/test.py", line 1096, in run_wsgi_app
beets> app_rv = app(environ, start_response)
beets> File "/nix/store/rcync2hhpzaw3zjg9lzx3pymhgxsrfbk-python3.8-Flask-1.1.2/lib/python3.8/site-packages/flask/app.py", line 2464, in __call__
beets> return self.wsgi_app(environ, start_response)
beets> File "/nix/store/rcync2hhpzaw3zjg9lzx3pymhgxsrfbk-python3.8-Flask-1.1.2/lib/python3.8/site-packages/flask/app.py", line 2450, in wsgi_app
beets> response = self.handle_exception(e)
beets> File "/nix/store/rcync2hhpzaw3zjg9lzx3pymhgxsrfbk-python3.8-Flask-1.1.2/lib/python3.8/site-packages/flask/app.py", line 1867, in handle_exception
beets> reraise(exc_type, exc_value, tb)
beets> File "/nix/store/rcync2hhpzaw3zjg9lzx3pymhgxsrfbk-python3.8-Flask-1.1.2/lib/python3.8/site-packages/flask/_compat.py", line 39, in reraise
beets> raise value
beets> File "/nix/store/rcync2hhpzaw3zjg9lzx3pymhgxsrfbk-python3.8-Flask-1.1.2/lib/python3.8/site-packages/flask/app.py", line 2446, in wsgi_app
beets> ctx.push()
beets> File "/nix/store/rcync2hhpzaw3zjg9lzx3pymhgxsrfbk-python3.8-Flask-1.1.2/lib/python3.8/site-packages/flask/ctx.py", line 396, in push
beets> self.match_request()
beets> File "/nix/store/rcync2hhpzaw3zjg9lzx3pymhgxsrfbk-python3.8-Flask-1.1.2/lib/python3.8/site-packages/flask/ctx.py", line 350, in match_request
beets> result = self.url_adapter.match(return_rule=True)
beets> File "/nix/store/2yp5874nib71k55984nsac0hdpbbfh7d-python3.8-Werkzeug-1.0.1/lib/python3.8/site-packages/werkzeug/routing.py", line 1873, in match
beets> rv = rule.match(path, method)
beets> File "/nix/store/2yp5874nib71k55984nsac0hdpbbfh7d-python3.8-Werkzeug-1.0.1/lib/python3.8/site-packages/werkzeug/routing.py", line 902, in match
beets> new_path = "|".join(self.build(result, False))
beets> File "/nix/store/2yp5874nib71k55984nsac0hdpbbfh7d-python3.8-Werkzeug-1.0.1/lib/python3.8/site-packages/werkzeug/routing.py", line 1040, in build
beets> return self._build(**values)
beets> File "<werkzeug routing>", line 1, in <builder:'/item/<idlist:ids>'>
beets> File "/build/source/beetsplug/web/__init__.py", line 172, in to_url
beets> return ','.join(value)
beets> TypeError: sequence item 0: expected str instance, int found
beets> -------------------- >> begin captured logging << --------------------
beets> beets: DEBUG: Sending event: database_change                                                                                                                                                                                                                                     [242/4479]
beets> beets: DEBUG: Sending event: database_change
beets> beets: DEBUG: Sending event: database_change
beets> beets: DEBUG: Sending event: item_removed
beets> beets: DEBUG: Sending event: database_change
beets> beets: DEBUG: Sending event: database_change
beets> beets: DEBUG: Sending event: database_change
beets> beets: DEBUG: Sending event: database_change
beets> beets: DEBUG: Sending event: database_change
beets> beets: DEBUG: Sending event: database_change
beets> beets: DEBUG: Sending event: database_change
beets> beets: DEBUG: Sending event: database_change
beets> --------------------- >> end captured logging << ---------------------
beets> ======================================================================
beets> ERROR: test_get_multiple_albums_by_id (test.test_web.WebPluginTest)
beets> ----------------------------------------------------------------------
beets> Traceback (most recent call last):
beets> File "/build/source/test/test_web.py", line 129, in test_get_multiple_albums_by_id
beets> response = self.client.get('/album/1,2')
beets> File "/nix/store/2yp5874nib71k55984nsac0hdpbbfh7d-python3.8-Werkzeug-1.0.1/lib/python3.8/site-packages/werkzeug/test.py", line 1006, in get
beets> return self.open(*args, **kw)
beets> File "/nix/store/rcync2hhpzaw3zjg9lzx3pymhgxsrfbk-python3.8-Flask-1.1.2/lib/python3.8/site-packages/flask/testing.py", line 222, in open
beets> return Client.open(
beets> File "/nix/store/2yp5874nib71k55984nsac0hdpbbfh7d-python3.8-Werkzeug-1.0.1/lib/python3.8/site-packages/werkzeug/test.py", line 970, in open
beets> response = self.run_wsgi_app(environ.copy(), buffered=buffered)
beets> File "/nix/store/2yp5874nib71k55984nsac0hdpbbfh7d-python3.8-Werkzeug-1.0.1/lib/python3.8/site-packages/werkzeug/test.py", line 861, in run_wsgi_app
beets> rv = run_wsgi_app(self.application, environ, buffered=buffered)
beets> File "/nix/store/2yp5874nib71k55984nsac0hdpbbfh7d-python3.8-Werkzeug-1.0.1/lib/python3.8/site-packages/werkzeug/test.py", line 1096, in run_wsgi_app
beets> app_rv = app(environ, start_response)
beets> File "/nix/store/rcync2hhpzaw3zjg9lzx3pymhgxsrfbk-python3.8-Flask-1.1.2/lib/python3.8/site-packages/flask/app.py", line 2464, in __call__
beets> return self.wsgi_app(environ, start_response)
beets> File "/nix/store/rcync2hhpzaw3zjg9lzx3pymhgxsrfbk-python3.8-Flask-1.1.2/lib/python3.8/site-packages/flask/app.py", line 2450, in wsgi_app
beets> response = self.handle_exception(e)
beets> File "/nix/store/rcync2hhpzaw3zjg9lzx3pymhgxsrfbk-python3.8-Flask-1.1.2/lib/python3.8/site-packages/flask/app.py", line 1867, in handle_exception
beets> reraise(exc_type, exc_value, tb)
beets> File "/nix/store/rcync2hhpzaw3zjg9lzx3pymhgxsrfbk-python3.8-Flask-1.1.2/lib/python3.8/site-packages/flask/_compat.py", line 39, in reraise
beets> raise value
beets> File "/nix/store/rcync2hhpzaw3zjg9lzx3pymhgxsrfbk-python3.8-Flask-1.1.2/lib/python3.8/site-packages/flask/app.py", line 2446, in wsgi_app
beets> ctx.push()
beets> File "/nix/store/rcync2hhpzaw3zjg9lzx3pymhgxsrfbk-python3.8-Flask-1.1.2/lib/python3.8/site-packages/flask/ctx.py", line 396, in push
beets> self.match_request()
beets> File "/nix/store/rcync2hhpzaw3zjg9lzx3pymhgxsrfbk-python3.8-Flask-1.1.2/lib/python3.8/site-packages/flask/ctx.py", line 350, in match_request
beets> result = self.url_adapter.match(return_rule=True)
beets> File "/nix/store/2yp5874nib71k55984nsac0hdpbbfh7d-python3.8-Werkzeug-1.0.1/lib/python3.8/site-packages/werkzeug/routing.py", line 1873, in match
beets> rv = rule.match(path, method)
beets> File "/nix/store/2yp5874nib71k55984nsac0hdpbbfh7d-python3.8-Werkzeug-1.0.1/lib/python3.8/site-packages/werkzeug/routing.py", line 902, in match
beets> new_path = "|".join(self.build(result, False))
beets> File "/nix/store/2yp5874nib71k55984nsac0hdpbbfh7d-python3.8-Werkzeug-1.0.1/lib/python3.8/site-packages/werkzeug/routing.py", line 1040, in build
beets> return self._build(**values)
beets> File "<werkzeug routing>", line 1, in <builder:'/album/<idlist:ids>'>
beets> File "/build/source/beetsplug/web/__init__.py", line 172, in to_url
beets> return ','.join(value)
beets> TypeError: sequence item 0: expected str instance, int found
beets> -------------------- >> begin captured logging << --------------------
beets> beets: DEBUG: Sending event: database_change                                                                                                                                                                                                                                     [188/4479]
beets> beets: DEBUG: Sending event: database_change
beets> beets: DEBUG: Sending event: database_change
beets> beets: DEBUG: Sending event: item_removed
beets> beets: DEBUG: Sending event: database_change
beets> beets: DEBUG: Sending event: database_change
beets> beets: DEBUG: Sending event: database_change
beets> beets: DEBUG: Sending event: database_change
beets> beets: DEBUG: Sending event: database_change
beets> beets: DEBUG: Sending event: database_change
beets> beets: DEBUG: Sending event: database_change
beets> beets: DEBUG: Sending event: database_change
beets> --------------------- >> end captured logging << ---------------------

...
```
**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@aszlig @domenkozar @pjones

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.15, NixOS, 20.09pre-git (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.09pre215936.93fd4b7f007"`
 - channels(bemeurer): `"home-manager"`
 - channels(cloud): `"home-manager, nixpkgs-unstable-20.09pre218717.05f0934825c"`
 - nixpkgs: `/run/current-system/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: beets
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91190
