From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ryujinx: 1.1.181 -> 1.1.213
Date: Fri, 12 Aug 2022 16:04:00 +0000
Message-ID: <185617.c1213274284@nixpkgs.nixlore.dev>
In-Reply-To: <185617@nixpkgs.nixlore.dev>
References: <185617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185617#issuecomment-1213274284
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update!

For me, even the Ryujinx version currently in nixpkgs is broken and fails to load `avutil` when decoding a video (e.g. in Mario Kart 8 Deluxe right after selecting “Single Player”). I fixed it with this patch:

```patch
diff --git a/pkgs/applications/emulators/ryujinx/default.nix b/pkgs/applications/emulators/ryujinx/default.nix
index 2fd507bc06d..fa2fe94c60a 100644
--- a/pkgs/applications/emulators/ryujinx/default.nix
+++ b/pkgs/applications/emulators/ryujinx/default.nix
@@ -58,7 +58,7 @@ buildDotnetModule rec {
   ];
 
   makeWrapperArgs = [
-    "--suffix PATH : ${lib.getBin ffmpeg}"
+    "--prefix LD_LIBRARY_PATH : ${lib.getLib ffmpeg}/lib"
   ];
 
   patches = [
```

After applying this, the version from this PR works, including Vulkan support.

Maybe you can add the patch to this PR to fix it. Otherwise I can also open a separate PR to fix it separately.
