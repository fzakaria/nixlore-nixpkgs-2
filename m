From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugtrain: init at v0.4.1
Date: Tue, 13 Oct 2020 16:10:23 +0000
Message-ID: <100333.c707849027@nixpkgs.nixlore.dev>
In-Reply-To: <100333@nixpkgs.nixlore.dev>
References: <100333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100333#issuecomment-707849027
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get some build errors when removing `pkg-config` from `buildInputs`.

You should put it in `nativeBuildInputs` instead:

```diff
diff --git i/pkgs/tools/misc/ugtrain/default.nix w/pkgs/tools/misc/ugtrain/default.nix
index 90504ead77b..0645645ae2b 100644
--- i/pkgs/tools/misc/ugtrain/default.nix
+++ w/pkgs/tools/misc/ugtrain/default.nix
@@ -16,8 +16,7 @@ stdenv.mkDerivation rec {
     sha256 = "0pw9lm8y83mda7x39874ax2147818h1wcibi83pd2x4rp1hjbkkn";
   };
 
-  nativeBuildInputs = [ autoreconfHook scanmem ];
-  buildInputs = [ pkg-config ];
+  nativeBuildInputs = [ autoreconfHook pkg-config scanmem ];
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/ugtrain/ugtrain";
```
