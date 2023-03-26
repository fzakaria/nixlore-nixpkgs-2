From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komikku: init at 1.15.0
Date: Sun, 26 Mar 2023 13:48:23 +0000
Message-ID: <220440.c1484102340@nixpkgs.nixlore.dev>
In-Reply-To: <220440@nixpkgs.nixlore.dev>
References: <220440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220440#issuecomment-1484102340
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobby285271 idk if there is any plan for the upstream to upgrade to webkitgtk-6.0, but this patch seems to work

```diff
diff --git a/komikku/debug_info.py b/komikku/debug_info.py
index c72e2efd..834dadbc 100644
--- a/komikku/debug_info.py
+++ b/komikku/debug_info.py
@@ -8,7 +8,7 @@ import platform
 
 gi.require_version('Adw', '1')
 gi.require_version('Gtk', '4.0')
-gi.require_version('WebKit2', '5.0')
+gi.require_version('WebKit', '6.0')
 gi.require_version('Soup', '3.0')
 
 from gi.repository import Adw
@@ -17,7 +17,7 @@ from gi.repository import GLib
 from gi.repository import Gsk
 from gi.repository import Gtk
 from gi.repository import Soup
-from gi.repository import WebKit2
+from gi.repository import WebKit as WebKit2
 
 from komikku.models.database import VERSION as DB_VERSION
 from komikku.utils import check_cmdline_tool
diff --git a/komikku/webview.py b/komikku/webview.py
index 281a183f..a4b57144 100644
--- a/komikku/webview.py
+++ b/komikku/webview.py
@@ -12,13 +12,13 @@ import platform
 import requests
 import time
 
-gi.require_version('WebKit2', '5.0')
+gi.require_version('WebKit', '6.0')
 
 from gi.repository import Gio
 from gi.repository import GLib
 from gi.repository import GObject
 from gi.repository import Gtk
-from gi.repository import WebKit2
+from gi.repository import WebKit as WebKit2
 
 from komikku.servers.exceptions import CfBypassError
 from komikku.utils import get_cache_dir
@@ -52,14 +52,13 @@ class Webview(Gtk.ScrolledWindow):
         self.webkit_webview = WebKit2.WebView()
         self.set_child(self.webkit_webview)
 
-        self.web_context = self.webkit_webview.get_context()
-        self.web_context.set_cache_model(WebKit2.CacheModel.DOCUMENT_VIEWER)
-        self.web_context.set_tls_errors_policy(WebKit2.TLSErrorsPolicy.IGNORE)
-        self.web_context.get_cookie_manager().set_persistent_storage(
+        self.network_session = self.webkit_webview.get_network_session()
+        self.network_session.set_tls_errors_policy(WebKit2.TLSErrorsPolicy.IGNORE)
+        self.network_session.get_cookie_manager().set_persistent_storage(
             os.path.join(get_cache_dir(), 'WebKitPersistentStorage.sqlite'),
             WebKit2.CookiePersistentStorage.SQLITE
         )
-        self.web_context.get_cookie_manager().set_accept_policy(WebKit2.CookieAcceptPolicy.ALWAYS)
+        self.network_session.get_cookie_manager().set_accept_policy(WebKit2.CookieAcceptPolicy.ALWAYS)
 
         self.window.stack.add_named(self, 'webview')
 
@@ -239,7 +238,7 @@ def bypass_cf(func):
                 return
 
             logger.debug(f'{server.id}: Page loaded, getting cookies...')
-            cookie_manager = webview.web_context.get_cookie_manager()
+            cookie_manager = webview.network_session.get_cookie_manager()
             cookie_manager.get_cookies(server.base_url, None, on_get_cookies_finish, None)
 
         def on_get_cookies_finish(cookie_manager, result, user_data):
```
