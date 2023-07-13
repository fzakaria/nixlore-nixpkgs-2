From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodehun: init at 3.0.2
Date: Thu, 13 Jul 2023 15:31:59 +0000
Message-ID: <243027.c1634455988@nixpkgs.nixlore.dev>
In-Reply-To: <243027@nixpkgs.nixlore.dev>
References: <243027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243027#issuecomment-1634455988
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This diff seems to fix the Darwin parts, but now it is failing elsewhere.
```diff
diff --git a/pkgs/development/tools/nodehun/default.nix b/pkgs/development/tools/nodehun/default.nix
index 5c57f2c18bf..1df4d8b8fb4 100644
--- a/pkgs/development/tools/nodehun/default.nix
+++ b/pkgs/development/tools/nodehun/default.nix
@@ -4,6 +4,8 @@
 , nodePackages
 , nodejs
 , python3
+, darwin
+, stdenv
 }:
 
 buildNpmPackage {
@@ -19,7 +21,9 @@ buildNpmPackage {
 
   npmDepsHash = "sha256-cr8zLJZ1470hzyqP1mOWvNBOf0HHoIsZgx8rCOhiFNw=";
 
-  nativeBuildInputs = [ nodePackages.node-gyp python3 ];
+  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.CoreServices ];
+  nativeBuildInputs = [nodePackages.node-gyp python3]
+    ++ lib.optionals stdenv.isDarwin [ darwin.cctools ];
   disallowedReferences = [ nodejs ];
   postInstall = ''
     # Only keep the necessary parts of build/Release to reduce closure size
```
I’m not very familiar with node stuff, so I did a search for the error message. It looks like `GetContents` was removed from v8 a while ago. Is this building on Linux?
```console
npm ERR! In file included from ../fsevents.cc:6:
npm ERR! ../../nan/nan.h:2536:8: warning: 'SetAccessor' is deprecated: Do signature check in accessor [-Wdeprecated-declarations]
npm ERR!   tpl->SetAccessor(
npm ERR!        ^
npm ERR! /nix/store/ax6rw8r6pmqw2p26hc6bljyf8072zlkd-nodejs-18.16.1-source/deps/v8/include/v8-template.h:837:3: note: 'SetAccessor' has been explicitly marked deprecated here
npm ERR!   V8_DEPRECATED("Do signature check in accessor")
npm ERR!   ^
npm ERR! /nix/store/ax6rw8r6pmqw2p26hc6bljyf8072zlkd-nodejs-18.16.1-source/deps/v8/include/v8config.h:460:35: note: expanded from macro 'V8_DEPRECATED'
npm ERR! # define V8_DEPRECATED(message) [[deprecated(message)]]
npm ERR!                                   ^
npm ERR! In file included from ../fsevents.cc:6:
npm ERR! In file included from ../../nan/nan.h:2884:
npm ERR! ../../nan/nan_typedarray_contents.h:34:43: error: no member named 'GetContents' in 'v8::ArrayBuffer'
npm ERR!       data   = static_cast<char*>(buffer->GetContents().Data()) + byte_offset;
npm ERR!                                   ~~~~~~~~^
npm ERR! 1 warning and 1 error generated.
```
