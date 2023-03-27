From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-vaapi-driver: 0.0.8 -> 0.0.9
Date: Mon, 27 Mar 2023 04:25:12 +0000
Message-ID: <221978.c1484471581@nixpkgs.nixlore.dev>
In-Reply-To: <221978@nixpkgs.nixlore.dev>
References: <221978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221978#issuecomment-1484471581
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already on the main branch upstream so probably on next release.

Another workaround is adding `-Wno-error`

```
diff --git a/pkgs/development/libraries/nvidia-vaapi-driver/default.nix b/pkgs/development/libraries/nvidia-vaapi-driver/default.nix
index 752c19fb2cf..60951a723f4 100644
--- a/pkgs/development/libraries/nvidia-vaapi-driver/default.nix
+++ b/pkgs/development/libraries/nvidia-vaapi-driver/default.nix
@@ -39,6 +39,11 @@ stdenv.mkDerivation rec {
     libva
   ];
 
+  NIX_CFLAGS_COMPILE = [
+    "-Wno-error=format="
+    "-Wno-error=int-conversion"
+  ];
+
   postFixup = ''
     addOpenGLRunpath "$out/lib/dri/nvidia_drv_video.so"
   '';
```

Will open a merge request.
