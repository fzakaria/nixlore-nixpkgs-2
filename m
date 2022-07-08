From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add derivation for ocs-url
Date: Fri, 08 Jul 2022 18:30:43 +0000
Message-ID: <180348.c1179260570@nixpkgs.nixlore.dev>
In-Reply-To: <180348@nixpkgs.nixlore.dev>
References: <180348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180348#issuecomment-1179260570
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following change gets something that runs for me and shows that I typed invalid URL:

```diff
--- a/pkgs/tools/misc/ocs-url/default.nix
+++ b/pkgs/tools/misc/ocs-url/default.nix
@@ -19,9 +19,8 @@ stdenv.mkDerivation rec {
   ];

   sourceRoot = "ocs-url";
-  dontWrapQtApps = true;

-  buildInputs = with libsForQt5.qt5; [ qtbase qtsvg qtquickcontrols qmake ];
+  buildInputs = with libsForQt5.qt5; [ qtbase qtsvg qtquickcontrols qmake wrapQtAppsHook ];

   # We are NOT in $sourceRoot here
   postUnpack = ''
```
