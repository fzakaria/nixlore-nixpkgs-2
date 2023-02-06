From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden: build from source
Date: Mon, 06 Feb 2023 15:15:58 +0000
Message-ID: <212712.c1419247049@nixpkgs.nixlore.dev>
In-Reply-To: <212712@nixpkgs.nixlore.dev>
References: <212712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212712#issuecomment-1419247049
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The binary build keeps resource files under opt, makes it look cleaner. Can we do the same with the source build?

@NickCao Done and force-pushed. I also re-verified that locale switching works correctly.

```diff
diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
index 52ee660432b..b6ae860718f 100644
--- a/pkgs/tools/security/bitwarden/default.nix
+++ b/pkgs/tools/security/bitwarden/default.nix
@@ -98,11 +98,12 @@ buildNpmPackage' {
     mkdir $out
 
     pushd apps/desktop/dist/linux-unpacked
-    cp -r locales resources{,.pak} $out
+    mkdir -p $out/opt/Bitwarden
+    cp -r locales resources{,.pak} $out/opt/Bitwarden
     popd
 
     makeWrapper '${electron}/bin/electron' "$out/bin/bitwarden" \
-      --add-flags $out/resources/app.asar \
+      --add-flags $out/opt/Bitwarden/resources/app.asar \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
       --set-default ELECTRON_IS_DEV 0 \
       --inherit-argv0
```
