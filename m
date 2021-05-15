From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replay-sorcery: init at 0.5.0
Date: Sat, 15 May 2021 13:26:13 +0000
Message-ID: <123045.c841658990@nixpkgs.nixlore.dev>
In-Reply-To: <123045@nixpkgs.nixlore.dev>
References: <123045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123045#issuecomment-841658990
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it normal for replay-sorcery to have such high CPU usage? I don't remember it being that high on arch.

Did you try setting your `audioDevice` to `system`? There's an upstream issue for high CPU in both replay-sorcery & pulseaudio: https://github.com/matanui159/ReplaySorcery/issues/94.

With that change `replay-sorcery` on my machine drops from ~66% CPU usage to ~2% and `pipewire-pulse` drops from ~60% to ~0%.

A patch has already been submitted to master that should fix this in the next release: https://github.com/matanui159/ReplaySorcery/commit/541bccc9487c0677091029f4e9c66ef921a428b3. I verified it with this:
```diff
diff --git a/pkgs/tools/video/replay-sorcery/default.nix b/pkgs/tools/video/replay-sorcery/default.nix
index 194471d9814..1a3c797c1ab 100644
--- a/pkgs/tools/video/replay-sorcery/default.nix
+++ b/pkgs/tools/video/replay-sorcery/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , substituteAll
 , cmake
 , pkg-config
@@ -23,9 +24,14 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-HPkSOwfwcg4jLUzKfqdXgLu7mgD5H4wb9d2BrqWQeHc=";
   };
 
-  # Patch in libnotify if support is enabled. Can't use makeWrapper
-  # since it would break the security wrapper in the NixOS module.
-  patches = lib.optional notifySupport (substituteAll {
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/matanui159/ReplaySorcery/commit/541bccc9487c0677091029f4e9c66ef921a428b3.patch";
+      sha256 = "QuSQAAL9zBPaoBzOg/0/1POlpWPvXpsNs+VufZ8W9lI=";
+    })
+  ] ++ lib.optional notifySupport (substituteAll {
+    # Patch in libnotify if support is enabled. Can't use makeWrapper
+    # since it would break the security wrapper in the NixOS module.
     src = ./hardcode-libnotify.patch;
     inherit libnotify;
   });
```

> Also, wouldn't it make sense to have a settings option in the module, for modifying the config file?

Yep, that makes sense. I'll add one.
