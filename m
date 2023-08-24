From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bark: init at unstable-2023-08-22
Date: Thu, 24 Aug 2023 19:58:37 +0000
Message-ID: <251208.r1594365153@nixpkgs.nixlore.dev>
In-Reply-To: <251208@nixpkgs.nixlore.dev>
References: <251208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251208#pullrequestreview-1594365153
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```patch
diff --git a/pkgs/tools/audio/bark/default.nix b/pkgs/tools/audio/bark/default.nix
index 1c21fa267e6f..bc65b9f5542e 100644
--- a/pkgs/tools/audio/bark/default.nix
+++ b/pkgs/tools/audio/bark/default.nix
@@ -1,30 +1,32 @@
 { rustPlatform
 , fetchFromGitHub
 , lib
-, pkgconfig
+, pkg-config
 , alsa-lib
 , speexdsp
 }:
-let
-  inherit (rustPlatform) buildRustPackage;
-in buildRustPackage {
+
+rustPlatform.buildRustPackage {
   pname = "bark";
-  version = "2023-08-24";
+  version = "unstable-2023-08-22";
+
   src = fetchFromGitHub {
     owner = "haileys";
     repo = "bark";
     rev = "2586b9fb58b496f8ef06f516c9cd3aace77521f7";
     hash = "sha256-sGroae6uJhB9UIpFmvt520Zs9k0ir7H8pGkhKJmVWek=";
   };
-  cargoHash = "sha256-r1y2QW/vAXqfdtOAdY/Bao6UQGhHiTVjPB94UgB/CUs=";
+
+  cargoHash = "sha256-OjlVn4fvKPm3UfqhKkv7cDuvK4mcLcQXPNPK+WScrMc=";
+
   buildInputs = [ alsa-lib speexdsp ];
-  nativeBuildInputs = [ pkgconfig ];
+  nativeBuildInputs = [ pkg-config ];
 
   meta = {
     description = "Live sync audio streaming for local networks";
     homepage = "https://github.com/haileys/bark";
     license = lib.licenses.agpl3Only;
-    maintainers = [ lib.maintainers.samw ];
+    maintainers = with lib.maintainers; [ samw ];
     platforms = lib.platforms.linux;
   };
 }
```

`pkgconfig` is an alias for `pkg-config`, which is why the ofborg eval failed :)
