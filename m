From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: add aarch64-darwin as a supportedSystem
Date: Mon, 31 May 2021 09:51:35 +0000
Message-ID: <124887.c851371247@nixpkgs.nixlore.dev>
In-Reply-To: <124887@nixpkgs.nixlore.dev>
References: <124887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124887#issuecomment-851371247
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect that most of these errors can be "softened" by an `assert` (or `throw`) that will properly disable those packages in cases where they're not fixed yet, e.g.
```diff
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -203 +203 @@ qtModule {
-    apple_sdk.libs.sandbox
+    (assert stdenv.isx86_64; apple_sdk.libs.sandbox) #FIXME: aarch64-darwin evaluation
```
