From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juce: init at 7.0.7
Date: Wed, 06 Sep 2023 16:39:07 +0000
Message-ID: <253561.r1613376032@nixpkgs.nixlore.dev>
In-Reply-To: <253561@nixpkgs.nixlore.dev>
References: <253561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253561#pullrequestreview-1613376032
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Would be nice to let the cmake hook do it's job instead of overriding `configurePhase` and `buildPhase`. See https://nixos.org/manual/nixpkgs/stable/#cmake for the hook.

I've tried this diff which seems to work:
```
diff --git a/pkgs/development/misc/juce/default.nix b/pkgs/development/misc/juce/default.nix
index 72dabe616087..4dbc896706c1 100644
--- a/pkgs/development/misc/juce/default.nix
+++ b/pkgs/development/misc/juce/default.nix
@@ -39,15 +39,7 @@ stdenv.mkDerivation rec {
     pcre # libpcre2-8.pc
   ];

-  configurePhase = ''
-    cmake -B cmake-build-install -DCMAKE_INSTALL_PREFIX=$out
-  '';
-
-  buildPhase = ''
-    cmake --build cmake-build-install --target install
-
-    runHook postBuild
-  '';
+  buildFlags = "install"; # specify target for make

   postBuild = ''
     mv $out/bin/JUCE-${version}/* $out/bin
```

However I noticed there was still some cmake trash in `$out/lib` for some reason and an `$out/include` directory with some stuff too. I also saw you tried to get rid of `$out/bin/JUCE-7.0.7` but it's still there with my patch. So I'm not too sure.

Another way could be to instead use the default cmake build target instead of install, and see if that works ?
