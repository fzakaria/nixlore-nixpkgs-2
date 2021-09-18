From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: fix cross-compilation, enable strictDeps
Date: Sat, 18 Sep 2021 12:32:02 +0000
Message-ID: <138303.c922269881@nixpkgs.nixlore.dev>
In-Reply-To: <138303@nixpkgs.nixlore.dev>
References: <138303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138303#issuecomment-922269881
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer to not change the doCheck, since it'll probably lead to people changing it back to true again (since the behavior is as you types).

I've gated the cmocka dependency behind `stdenv.buildPlatform == stdenv.hostPlatform`, since I can't get it to build for pkgsStatic. That's another issue to solve, and the dependency is not needed when tests are not built.

A patch that gets cmocka to build *further*
```patch
diff --git a/pkgs/development/libraries/cmocka/default.nix b/pkgs/development/libraries/cmocka/default.nix
index 9bfbc410c00..b3969792552 100644
--- a/pkgs/development/libraries/cmocka/default.nix
+++ b/pkgs/development/libraries/cmocka/default.nix
@@ -12,6 +12,12 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
+  cmakeFlags = [
+    "-DWITH_EXAMPLES=${lib.boolToString (stdenv.buildPlatform == stdenv.hostPlatform)}"
+    "-DWITH_STATIC_LIB=${lib.boolToString (stdenv.hostPlatform.isStatic)}"
+    "-DUNIT_TESTING=${lib.boolToString (stdenv.buildPlatform == stdenv.hostPlatform)}"
+  ];
+
   meta = with lib; {
     description = "Lightweight library to simplify and generalize unit tests for C";
```
