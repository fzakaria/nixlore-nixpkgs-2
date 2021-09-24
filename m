From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] proj: 7.2.1 -> 8.1.1
Date: Fri, 24 Sep 2021 05:44:04 +0000
Message-ID: <138479.c926361956@nixpkgs.nixlore.dev>
In-Reply-To: <138479@nixpkgs.nixlore.dev>
References: <138479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138479#issuecomment-926361956
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Does anybody object to merging this? I wanna emphasize that this disables `mapnik` and `qlandkartegt`.
> 
> What about using proj_7 with qlandkartegt to not broke it? I still use qlandkartegt.

Can you try whether it works with the following patch?
```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f1a830e964e..0f847412114 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26900,7 +26900,10 @@ with pkgs;

   qimgv = libsForQt5.callPackage ../applications/graphics/qimgv { };

-  qlandkartegt = libsForQt514.callPackage ../applications/misc/qlandkartegt {};
+  qlandkartegt = libsForQt514.callPackage ../applications/misc/qlandkartegt {
+    proj = proj_7;
+    gdal = gdal.override { proj = proj_7; };
+  };

   garmindev = callPackage ../applications/misc/qlandkartegt/garmindev.nix {};
```

EDIT: It can't really work because GDAL has too many dependencies using PROJ, which we'd also have to override. I suggest we stick with the current solution and you use an overlay that replaces `proj` with `proj_7` or move to QMapShack. If you have a better suggestion, go ahead.
By the way, the AUR package has the same problem: https://aur.archlinux.org/packages/qlandkartegt/#comment-808754
