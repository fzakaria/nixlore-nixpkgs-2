From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: build with VoIP support
Date: Sun, 24 Jan 2021 16:14:02 +0000
Message-ID: <110595.c766375105@nixpkgs.nixlore.dev>
In-Reply-To: <110595@nixpkgs.nixlore.dev>
References: <110595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110595#issuecomment-766375105
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this onto #110608 with the additonal changeset

```
diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
index e4473049ddc..3c08d9bae51 100644
--- a/pkgs/applications/networking/instant-messengers/nheko/default.nix
+++ b/pkgs/applications/networking/instant-messengers/nheko/default.nix
@@ -32,7 +32,9 @@ let
   voipDeps = with gst_all_1; [
     gstreamer
     gst-plugins-base
-    gst-plugins-good
+    (gst-plugins-good.override {
+      qt5Support = true;
+    })
     gst-plugins-bad
     libnice
   ];
```
to enable qt5support in the gst plugin and successfully tested a video call.
