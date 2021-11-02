From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Tue, 02 Nov 2021 21:36:58 +0000
Message-ID: <144197.c958186022@nixpkgs.nixlore.dev>
In-Reply-To: <144197@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#issuecomment-958186022
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> thanks @thiagokokada Can you try [symphorien/nix-du@c1ee088](https://github.com/symphorien/nix-du/commit/c1ee0883ae318964136a75e32ba57fac70cc48b1) ? Otherwise, setting doCheck = stdenv.isLinux should be enough.

With the following diff `nix-du` now builds fine with this branch on `x86_64-darwin`:

```diff
diff --git a/pkgs/tools/package-management/nix-du/default.nix b/pkgs/tools/package-management/nix-du/default.nix
index 09a5ddbe872..3cb9ea87260 100644
--- a/pkgs/tools/package-management/nix-du/default.nix
+++ b/pkgs/tools/package-management/nix-du/default.nix
@@ -17,8 +17,8 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "symphorien";
     repo = "nix-du";
-    rev = "v${version}";
-    sha256 = "0nl451xfby8krxl2wyn91mm0rvacj1718qbqw6k56dwsqlnnxmx0";
+    rev = "c1ee0883ae318964136a75e32ba57fac70cc48b1";
+    sha256 = "sha256-Z4Kz+DCUTTmODAMEbVxSdR1ksCWoy2xMC3ir3eEJzzY=";
   };

   cargoSha256 = "0swdlp3qdisr8gxihg5syplzssggx9avmdb2w70056436046gs1r";
```
