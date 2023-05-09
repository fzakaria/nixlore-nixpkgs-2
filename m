From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openocd: use packaged libjaylink and jimtcl instead of bundled copies
Date: Tue, 09 May 2023 10:21:26 +0000
Message-ID: <230806.c1539879858@nixpkgs.nixlore.dev>
In-Reply-To: <230806@nixpkgs.nixlore.dev>
References: <230806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230806#issuecomment-1539879858
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR makes the openocd package unavailable on darwin

Nevermind. It's easier to just enable libjaylink for darwin.

Can you please apply the following patch?

``` patch
diff --git a/pkgs/development/libraries/libjaylink/default.nix b/pkgs/development/libraries/libjaylink/default.nix
index 84ce6e9f259..5d461940dce 100644
--- a/pkgs/development/libraries/libjaylink/default.nix
+++ b/pkgs/development/libraries/libjaylink/default.nix
@@ -31,6 +31,6 @@ stdenv.mkDerivation rec {
     description = "libjaylink is a shared library written in C to access SEGGER J-Link and compatible devices.";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ felixsinger ];
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
```
