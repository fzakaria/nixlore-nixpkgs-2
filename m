From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autogen: try fixing on darwin
Date: Mon, 10 Aug 2020 12:55:57 +0000
Message-ID: <90284.c671336808@nixpkgs.nixlore.dev>
In-Reply-To: <90284@nixpkgs.nixlore.dev>
References: <90284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90284#issuecomment-671336808
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to help:
```diff
diff --git a/pkgs/development/tools/misc/autogen/default.nix b/pkgs/development/tools/misc/autogen/default.nix
index 3e634bedfd1..66a56669e4b 100644
--- a/pkgs/development/tools/misc/autogen/default.nix
+++ b/pkgs/development/tools/misc/autogen/default.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
   '' + stdenv.lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     # remove /build/** from RPATHs
     for f in "$bin"/bin/*; do
-      local nrp="$(patchelf --print-rpath "$f" | sed -E 's@(:|^)/build/[^:]*:@\1@g')"
+      local nrp="$(patchelf --print-rpath "$f" | sed -E 's@(:|^)/build/[^:]*:@\1@g' | sed -E 's@(:|^)/tmp/nix-build[^:]*:@\1@g')"
       patchelf --set-rpath "$nrp" "$f"
     done
   '';
```
Sandbox on my ARMv7l is set to false, so the build path is `/tmp/nix-build-*`
