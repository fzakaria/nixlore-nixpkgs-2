From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: 125.1 -> 126.1
Date: Mon, 08 Mar 2021 20:02:53 +0000
Message-ID: <115442.c793036123@nixpkgs.nixlore.dev>
In-Reply-To: <115442@nixpkgs.nixlore.dev>
References: <115442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115442#issuecomment-793036123
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This really naive patch prevents that particular error (`arc.graphics.gl.FrameBuffer.dispose()` being null):

```diff
diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
index af8ff5f24f9..11ed6d5ce0a 100644
--- a/pkgs/games/mindustry/default.nix
+++ b/pkgs/games/mindustry/default.nix
@@ -127,6 +127,9 @@ stdenv.mkDerivation rec {
     # ensure the prebuilt shared objects don't accidentally get shipped
     rm Arc/natives/natives-desktop/libs/libarc*.so
     rm Arc/backends/backend-sdl/libs/linux64/libsdl-arc*.so
+
+    substituteInPlace Mindustry/core/src/mindustry/game/Schematics.java \
+      --replace "shadowBuffer.dispose();" "if (shadowBuffer != null) { shadowBuffer.dispose(); shadowBuffer = null; }"
   '' + cleanupMindustrySrc;
 
   buildInputs = lib.optionals enableClient [
```

I am afraid however that's not the full story.
