From: "Alex Griffin" <a@ajgrf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nyxt: Disable WEBKIT_FORCE_SANDBOX
Date: Mon, 11 Jul 2022 20:27:47 +0000
Message-ID: <181159.patch.a92b7bec95b0@nixpkgs.nixlore.dev>
In-Reply-To: <181159@nixpkgs.nixlore.dev>
References: <181159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181159/commits/a92b7bec95b0c4eb224ff23a4aa2695998f5550a
X-GitHub-Login: axgfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This environment variable is now set in the development master branch,
and the browser won't run without it.
---
 pkgs/applications/networking/browsers/nyxt/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/networking/browsers/nyxt/default.nix b/pkgs/applications/networking/browsers/nyxt/default.nix
index 7c1cb7f04a71..9f12663eb771 100644
--- a/pkgs/applications/networking/browsers/nyxt/default.nix
+++ b/pkgs/applications/networking/browsers/nyxt/default.nix
@@ -38,6 +38,12 @@ stdenv.mkDerivation rec {
       cp -f $src/lib/common-lisp/nyxt/assets/nyxt_''${i}x''${i}.png "$out/share/icons/hicolor/''${i}x''${i}/apps/nyxt.png"
     done
 
+    # REMOVE ME on update. This environment variable is now set in the development
+    # master branch, so this won't be necessary in future releases.
+    gappsWrapperArgs+=(
+      --set WEBKIT_FORCE_SANDBOX 0
+    )
+
     mkdir -p $out/bin && makeWrapper $src/bin/nyxt $out/bin/nyxt \
       --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "${GST_PLUGIN_SYSTEM_PATH_1_0}" \
       --argv0 nyxt "''${gappsWrapperArgs[@]}"
