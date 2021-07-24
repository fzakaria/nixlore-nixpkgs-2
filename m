From: "ydlr" <ydlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: 1.12.1 -> 1.12.2
Date: Sat, 24 Jul 2021 21:40:54 +0000
Message-ID: <129094.c886114462@nixpkgs.nixlore.dev>
In-Reply-To: <129094@nixpkgs.nixlore.dev>
References: <129094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129094#issuecomment-886114462
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure this works around the underlying issue. Pleroma builds, at least. It copies the dependencies listed in ERL_LIBS into _build. As @happysalada mentioned, there used to be a bootstrap script that build-mix called to achieve this, but it was removed because we thought it wouldn't be needed any longer.
```
diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index 728d249c97d..fcb24591983 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -42,6 +42,27 @@ let
     nativeBuildInputs = nativeBuildInputs ++ [ elixir hex ];
     propagatedBuildInputs = propagatedBuildInputs ++ beamDeps;
+    configurePhase = attrs.configurePhase or ''
+      runHook preConfigure
+
+      mkdir -p _build/$MIX_ENV/lib
+      while read -d ':' lib
+      do
+        for dir in $(ls $lib)
+        do
+          # Strip version number for directory name if it exists, so naming of
+          # all libs matches what mix's expectation.
+          dest=$(echo "$dir" | cut -d '-' -f1)
+          [[ $MIX_DEBUG -eq 1 ]] && echo "Linking $lib/$dir to _build/$MIX_ENV/lib/$dest"
+          # Symlink libs to _build so that mix can find them when compiling.
+          # This is what allows mix to compile the package without searching
+          # for dependencies over the network.
+          ln -s $lib/$dir _build/$MIX_ENV/lib/$dest
+        done
+      done <<< "$ERL_LIBS:"
+      runHook postConfigure
+    '';
+
     buildPhase = attrs.buildPhase or ''
       runHook preBuild
       export HEX_HOME="$TEMPDIR/hex"
```
