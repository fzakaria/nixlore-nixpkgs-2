From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: fix build on darwin
Date: Sun, 02 Apr 2023 10:25:47 +0000
Message-ID: <219412.c1493290938@nixpkgs.nixlore.dev>
In-Reply-To: <219412@nixpkgs.nixlore.dev>
References: <219412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219412#issuecomment-1493290938
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jrolfs  Can you try this change?
```diff
--- a/pkgs/tools/misc/atuin/default.nix
+++ b/pkgs/tools/misc/atuin/default.nix
@@ -6,7 +6,7 @@
 , libiconv
 , Security
 , SystemConfiguration
-, xvfb-run
+, withXvfb-run ? lib.meta.availableOn stdenv.hostPlatform xvfb-run, xvfb-run
 , nixosTests
 }:

@@ -34,11 +34,11 @@ rustPlatform.buildRustPackage rec {
       --zsh <($out/bin/atuin gen-completions -s zsh)
   '';

-  nativeCheckInputs = lib.optionals xvfb-run.meta.available [
+  nativeCheckInputs = lib.optionals withXvfb-run [
     xvfb-run
   ];

-  checkPhase = lib.optionalString xvfb-run.meta.available ''
+  checkPhase = lib.optionalString withXvfb-run ''
     runHook preCheck
     xvfb-run cargo test
     runHook postCheck
```
