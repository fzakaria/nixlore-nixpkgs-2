From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: geary's tests fail on master
Date: Sat, 03 Apr 2021 11:32:46 +0000
Message-ID: <118394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118394
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Geary's test currently fail which is holding the unstable channel back.

Here's the [Hydra log](https://hydra.nixos.org/build/140661109/nixlog/1).

I've inserted a `print` to print the actual value of the failing assertion:

* Expected: `"0;;Comic Sans;144;rgb(255, 127, 1)"`
* Actual: `"0;;Comic Sans;150.39404296875;rgb(255, 127, 1)"`

Seems to be a weird issue likely introduced by a dependency update, but I haven't had the time to bisect yet.

Used patch
```diff
diff '--color=auto' -r -U 5 geary-3.38.1/test/js/composer-page-state-test.vala patched/test/js/composer-page-state-test.vala
--- geary-3.38.1/test/js/composer-page-state-test.vala	2020-10-04 11:15:37.015579500 +0200
+++ patched/test/js/composer-page-state-test.vala	2021-04-03 12:08:28.068201942 +0200
@@ -140,15 +140,16 @@
     public void edit_context_font() throws Error {
         string html = "<p id=\"test\" style=\"font-family: Comic Sans; font-size: 144; color: #FF7F01\">para</p>";
         load_body_fixture(html);
 
         try {
-            assert(
+            string res =
                 Util.JS.to_string(
                     run_javascript(@"new EditContext(document.getElementById('test')).encode()")
-                    .get_js_value()
-                ) == "0;;Comic Sans;144;rgb(255, 127, 1)");
+                    .get_js_value());
+            print("Result %s\n", res);
+            assert(res == "0;;Comic Sans;144;rgb(255, 127, 1)");
         } catch (Util.JS.Error err) {
             print("Util.JS.Error: %s\n", err.message);
             assert_not_reached();
         } catch (Error err) {
             print("WKError: %s\n", err.message);
```
**To Reproduce**

`nix-build -A gnome3.geary`

**Notify maintainers**

@hedning @jtojnar @worldofpeace @dasj19 @maxeaubrey

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: gnome3.geary
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118394
