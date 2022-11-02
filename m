From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Wed, 02 Nov 2022 17:48:17 +0000
Message-ID: <192285.c1301009572@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#issuecomment-1301009572
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the headless variant of ffmpeg:

```diff
diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
index eafff1ce2b0..613a6adce89 100644
--- a/nixos/modules/services/web-apps/akkoma.nix
+++ b/nixos/modules/services/web-apps/akkoma.nix
@@ -836,7 +836,7 @@ in {
     };
 
     systemd.services.akkoma = let
-      runtimeInputs = with pkgs; [ coreutils gawk gnused imagemagick ffmpeg exiftool ];
+      runtimeInputs = with pkgs; [ coreutils gawk gnused imagemagick ffmpeg-headless exiftool ];
     in {
       description = "Akkoma social network";
       documentation = [ "https://docs.akkoma.dev/stable/" ];
```
