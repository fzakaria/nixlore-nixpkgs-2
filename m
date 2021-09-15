From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{web,desktop}: 1.8.4 -> 1.8.5
Date: Wed, 15 Sep 2021 09:29:37 +0000
Message-ID: <137869.r754884812@nixpkgs.nixlore.dev>
In-Reply-To: <137869@nixpkgs.nixlore.dev>
References: <137869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137869#pullrequestreview-754884812
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You will have to remove this now included patch:
```diff
--- a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
+++ b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
@@ -34,13 +34,6 @@ mkYarnPackage rec {
   name = "element-desktop-${version}";
   inherit version src;
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/vector-im/element-desktop/commit/96e5389779f60c91b8fe80d7bd9af413d72ec61f.patch";
-      sha256 = "sha256-82I5BDNDWIfp+m2HpzTA5+39hMv2bTbmJlXfM4YUjDY=";
-    })
-  ];
-
   packageJSON = ./element-desktop-package.json;
   yarnNix = ./element-desktop-yarndeps.nix;
 ```
