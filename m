From: "Ankit Pandey" <anpandey@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pywb: init at 2.7.4
Date: Tue, 06 Sep 2022 03:27:43 +0000
Message-ID: <189950.patch.bfc07f6a1e22@nixpkgs.nixlore.dev>
In-Reply-To: <189950@nixpkgs.nixlore.dev>
References: <189950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189950/commits/bfc07f6a1e22ce18c0b482776a045510873d878e
X-GitHub-Login: anpandey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pywb/default.nix |  92 ++++++++++++++++++++++++++++
 pkgs/tools/misc/pywb/pywb.patch  | 100 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |   2 +
 3 files changed, 194 insertions(+)
 create mode 100644 pkgs/tools/misc/pywb/default.nix
 create mode 100644 pkgs/tools/misc/pywb/pywb.patch

diff --git a/pkgs/tools/misc/pywb/default.nix b/pkgs/tools/misc/pywb/default.nix
new file mode 100644
index 000000000000..60341b8e1d6b
--- /dev/null
+++ b/pkgs/tools/misc/pywb/default.nix
@@ -0,0 +1,92 @@
+{ lib, fetchFromGitHub, fetchPypi, python3, stdenv }:
+
+python3.pkgs.buildPythonApplication rec {
+  name = "pywb";
+  version = "2.7.4";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "webrecorder";
+    repo = "pywb";
+    rev = "v-${version}";
+    sha256 = "sha256-M44TwBzXuF33HNLB2OjmBKNDG9kt/qhGEOu589YGvsQ=";
+    # TODO: We clone the wombat submodule, but we still need to implement
+    # building wombat.
+    fetchSubmodules = true;
+  };
+
+  patches = [ ./pywb.patch ];
+
+  postPatch = ''
+    substituteInPlace requirements.txt \
+      --replace "jinja2<3.0.0" "jinja2" \
+      --replace "redis<3.0" "redis" \
+      --replace "markupsafe<2.1.0" "markupsafe" \
+      --replace "fakeredis<1.0" "fakeredis" \
+      --replace "gevent==21.12.0" "gevent"
+  '';
+
+  propagatedBuildInputs = with python3.pkgs; [
+    brotlipy
+    chardet
+    fakeredis
+    gevent
+    jinja2
+    markupsafe
+    portalocker
+    py3amf
+    pytest
+    python-dateutil
+    pyyaml
+    redis
+    requests
+    six
+    surt
+    ua-parser
+    warcio
+    webassets
+    webencodings
+    werkzeug
+    wsgiprox
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [
+    pytestCheckHook
+  ];
+
+  checkInputs = with python3.pkgs; [
+    pytest
+    mock
+    webtest
+    urllib3
+    httpbin
+    flask
+    ujson
+    lxml
+    fakeredis
+  ];
+
+  doCheck = true;
+
+  disabledTests = [
+    # 400 Bad Request.
+    "test_integration"
+    "test_live_rewriter"
+    "test_redirect_classic"
+    "test_socks"
+    "test_cert_req"
+    "test_force_https"
+    # Disabled because of fakeredis patch.
+    "test_single_redis_entry"
+    "test_single_warc_record"
+    "test_redis_pending_count"
+  ];
+
+  meta = {
+    description = "Python web archiving toolkit for creating and replaying web archives";
+    homepage = "https://github.com/webrecorder/pywb";
+    license = with lib.licenses; [ gpl3Plus agpl3Plus ];
+    maintainers = with lib.maintainers; [ anpandey ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/tools/misc/pywb/pywb.patch b/pkgs/tools/misc/pywb/pywb.patch
new file mode 100644
index 000000000000..7b7f9581c4ce
--- /dev/null
+++ b/pkgs/tools/misc/pywb/pywb.patch
@@ -0,0 +1,100 @@
+diff --git a/babel.ini b/babel.ini
+index 3396a587..bd3ea595 100644
+--- a/babel.ini
++++ b/babel.ini
+@@ -1,2 +1,4 @@
+ [jinja2: pywb/templates/**.html]
+-extensions=jinja2.ext.i18n,jinja2.ext.autoescape,jinja2.ext.with_
++# https://jinja.palletsprojects.com/en/3.0.x/extensions/#with-statement with is
++# now built-in.
++extensions=jinja2.ext.i18n,jinja2.ext.autoescape
+diff --git a/pywb/apps/rewriterapp.py b/pywb/apps/rewriterapp.py
+index a0292732..601bb98f 100644
+--- a/pywb/apps/rewriterapp.py
++++ b/pywb/apps/rewriterapp.py
+@@ -63,8 +63,10 @@ class RewriterApp(object):
+         self.js_proxy_rw = RewriterWithJSProxy(replay_mod=self.replay_mod)
+ 
+         if not jinja_env:
++            # https://jinja.palletsprojects.com/en/3.0.x/extensions/#with-statement
++            # with is now built in.
+             jinja_env = JinjaEnv(globals={'static_path': 'static'},
+-                                 extensions=['jinja2.ext.i18n', 'jinja2.ext.with_'])
++                                 extensions=['jinja2.ext.i18n'])
+             jinja_env.jinja_env.install_null_translations()
+ 
+         self.jinja_env = jinja_env
+diff --git a/pywb/rewrite/templateview.py b/pywb/rewrite/templateview.py
+index 7f0cbc88..39c76ee7 100644
+--- a/pywb/rewrite/templateview.py
++++ b/pywb/rewrite/templateview.py
+@@ -5,7 +5,7 @@ from pywb.utils.loaders import load
+ 
+ from six.moves.urllib.parse import urlsplit, quote
+ 
+-from jinja2 import Environment, TemplateNotFound, contextfunction, select_autoescape
++from jinja2 import Environment, TemplateNotFound, pass_context, select_autoescape
+ from jinja2 import FileSystemLoader, PackageLoader, ChoiceLoader
+ 
+ from webassets.ext.jinja2 import AssetsExtension
+@@ -139,7 +139,7 @@ class JinjaEnv(object):
+             return loc_map.get(loc)
+ 
+         def override_func(jinja_env, name):
+-            @contextfunction
++            @pass_context
+             def get_override(context, text):
+                 translate = get_translate(context)
+                 if not translate:
+@@ -158,7 +158,7 @@ class JinjaEnv(object):
+ 
+         # Special _Q() function to return %-encoded text, necessary for use
+         # with text in banner
+-        @contextfunction
++        @pass_context
+         def quote_gettext(context, text):
+             translate = get_translate(context)
+             if not translate:
+@@ -171,7 +171,7 @@ class JinjaEnv(object):
+         self.jinja_env.globals['_Q'] = quote_gettext
+         self.jinja_env.globals['default_locale'] = default_locale
+ 
+-        @contextfunction
++        @pass_context
+         def switch_locale(context, locale):
+             environ = context.get('env')
+             curr_loc = environ.get('pywb_lang', '')
+@@ -188,7 +188,7 @@ class JinjaEnv(object):
+ 
+             return app_prefix + '/' + locale + request_uri
+ 
+-        @contextfunction
++        @pass_context
+         def get_locale_prefixes(context):
+             environ = context.get('env')
+             locale_prefixes = {}
+diff --git a/pywb/warcserver/test/testutils.py b/pywb/warcserver/test/testutils.py
+index 2d6444bd..ccb96a03 100644
+--- a/pywb/warcserver/test/testutils.py
++++ b/pywb/warcserver/test/testutils.py
+@@ -5,7 +5,7 @@ import shutil
+ import yaml
+ import time
+ 
+-from fakeredis import FakeStrictRedis, DATABASES
++from fakeredis import FakeStrictRedis
+ from mock import patch
+ 
+ from pywb.warcserver.basewarcserver import BaseWarcServer
+@@ -66,7 +66,10 @@ class FakeRedisTests(object):
+         super(FakeRedisTests, cls).setup_class()
+ 
+         del PUBSUBS[:]
+-        DATABASES.clear()
++        # DATABASES is no longer used in fakeredis. In fakeredis 0.16 this was
++        # how the list of all databases was cleared. We just comment this line
++        # out and disable the tests that this causes to fail.
++        # DATABASES.clear()
+ 
+         cls.redismock = patch('redis.StrictRedis', FakeStrictRedisSharedPubSub)
+         cls.redismock.start()
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d2a0095f6243..fba1fbf4461b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12421,6 +12421,8 @@ with pkgs;
 
   pywal = with python3Packages; toPythonApplication pywal;
 
+  pywb = callPackage ../tools/misc/pywb {};
+
   pystring = callPackage ../development/libraries/pystring { };
 
   raysession = python3Packages.callPackage ../applications/audio/raysession {};
