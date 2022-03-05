From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remove networkmanager098
Date: Sat, 05 Mar 2022 15:38:44 +0000
Message-ID: <162904.c1059784667@nixpkgs.nixlore.dev>
In-Reply-To: <162904@nixpkgs.nixlore.dev>
References: <162904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162904#issuecomment-1059784667
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still used in `pkgs/build-support/appimage/default.nix`, so I have to wonder if we can get rid of this 9y old version altogether now.

```patch
diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 9ceaab88946..327e1a5debe 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -123,7 +123,7 @@ rec {
       atk
       at-spi2-atk
       libudev0-shim
-      networkmanager098
+      networkmanager
 
       xorg.libXt
       xorg.libXmu
```

and I build tested every package that uses `wrapAppImage`.

 WDYT?
