From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pidgin` does not like `plugins` override via overlays
Date: Sun, 27 Feb 2022 10:07:56 +0000
Message-ID: <162061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162061
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I would prefer `pidgin` to always contain `window_merge` plugin. Here is my attempt:

```
$ nix build --impure --expr 'with import ./. { overlays = [(final: prev: { pidgin = prev.pidgin.override ({ plugins = [prev.pidgin-window-merge]; }); })]; }; pidgin'
error: infinite recursion encountered

       at //builtin/derivation.nix:19:19:
(use '--show-trace' to show detailed location information)
```

Before that I used `pidgin-with-plugins` attribute for the similar purpose.

I think recursion is a manifestation of confusion of `pidgin` being an SDK for plugins (and binary itself) and `pidgin` being a wrapper around SDK, pidgin binary and plugins. Should plugins use some other attribute?

### Notify maintainers

@vcunat

One of the options would be to always use wrapper that embeds unwrapped pidgin:

```diff
--- a/pkgs/applications/networking/instant-messengers/pidgin-plugins/window-merge/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin-plugins/window-merge/default.nix
@@ -12 +12 @@ stdenv.mkDerivation rec {
-  buildInputs = [ pidgin ];
+  buildInputs = [ pidgin.unwrapped ];
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
index bd6febeaf9d..0e6c56bde29 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
@@ -95,5 +95,4 @@ let unwrapped = stdenv.mkDerivation rec {
-in if plugins == [] then unwrapped
-    else callPackage ./wrapper.nix {
-      inherit plugins;
-      pidgin = unwrapped;
-    }
+in callPackage ./wrapper.nix {
+  inherit plugins;
+  pidgin = unwrapped;
+}
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/wrapper.nix b/pkgs/applications/networking/instant-messengers/pidgin/wrapper.nix
index d5641c24fb0..12c532c90df 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/wrapper.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/wrapper.nix
@@ -10,0 +11,3 @@ in symlinkJoin {
+  passthru = {
+    unwrapped = pidgin;
+  };
```

Or alternatively expose 2 attributes:
- `pidgin` (with meaning of former `pidgin-with-plugins`)
- `pidgin-unwraped` (with meaning of former `pidgin` without plugins)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162061
