From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cinnamon Menu Editor - Properties, Edit Desktop File dont work
Date: Wed, 17 Aug 2022 13:56:04 +0000
Message-ID: <129946.c1218045315@nixpkgs.nixlore.dev>
In-Reply-To: <129946@nixpkgs.nixlore.dev>
References: <129946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129946#issuecomment-1218045315
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
index 3581355387e..3846358cc2a 100644
--- a/pkgs/desktops/cinnamon/cinnamon-common/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
@@ -132,11 +132,18 @@ stdenv.mkDerivation rec {
     intltool
     gtk-doc
     perl
+    python3.pkgs.wrapPython
   ];
 
+  dontWrapPythonPrograms = true;
+
   # use locales from cinnamon-translations (not using --localedir because datadir is used)
   postInstall = ''
     ln -s ${cinnamon-translations}/share/locale $out/share/locale
+
+    # https://github.com/NixOS/nixpkgs/issues/129946
+    buildPythonPath "${python3.pkgs.xapp}"
+    patchPythonScript $out/share/cinnamon/cinnamon-desktop-editor/cinnamon-desktop-editor.py
   '';
 
   postPatch = ''
```

This patch fixes the issue, if nobody wish to investigate on this issue I will go ahead and commit this change on next cinnamon update.

Edit: Ah I probably don't need to set dontWrapPythonPrograms

Edit 2: Non English user can still encounter some l10n issues like translated strings are not modified, we will track the issue in #121307
