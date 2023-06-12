From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] topiary: Add passthru.updateScript
Date: Mon, 12 Jun 2023 15:39:57 +0000
Message-ID: <237374.patch.a09afc8dacfc@nixpkgs.nixlore.dev>
In-Reply-To: <237374@nixpkgs.nixlore.dev>
References: <237374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237374/commits/a09afc8dacfcf4fe3a551f557268b8488cc7c675
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows to use standard

```
  nix-shell maintainers/scripts/update.nix --argstr package topiary
```

to update topiary
---
 pkgs/development/tools/misc/topiary/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/misc/topiary/default.nix b/pkgs/development/tools/misc/topiary/default.nix
index 2a95486f79e8..1ffcaaac5df0 100644
--- a/pkgs/development/tools/misc/topiary/default.nix
+++ b/pkgs/development/tools/misc/topiary/default.nix
@@ -1,6 +1,7 @@
 { lib
 , rustPlatform
 , fetchFromGitHub
+, nix-update-script
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -42,6 +43,8 @@ rustPlatform.buildRustPackage rec {
     install -Dm444 languages/* -t $out/share/languages
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "A uniform formatter for simple languages, as part of the Tree-sitter ecosystem";
     homepage = "https://github.com/tweag/topiary";
