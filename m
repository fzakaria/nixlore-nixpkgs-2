From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: 2.4.1 -> 2.4.2
Date: Sat, 08 Aug 2020 12:02:01 +0000
Message-ID: <93761.c670920922@nixpkgs.nixlore.dev>
In-Reply-To: <93761@nixpkgs.nixlore.dev>
References: <93761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93761#issuecomment-670920922
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes that would make it build
```diff
--- a/pkgs/applications/audio/audacity/default.nix
+++ b/pkgs/applications/audio/audacity/default.nix
@@ -20,6 +20,10 @@ stdenv.mkDerivation rec {
     "--with-libsamplerate"
   ];
 
+  cmakeFlags = [
+    "-Daudacity_use_pch=OFF"
+  ];
+
   # audacity only looks for lame and ffmpeg at runtime, so we need to link them in manually
   NIX_LDFLAGS = toString [
     # LAME
```
but if I do so, I'm getting the crashes described in #94865.
