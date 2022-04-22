From: "stepcut" <stepcut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davinci-resolve.beta: init at 17.4.6
Date: Fri, 22 Apr 2022 19:17:22 +0000
Message-ID: <167113.c1106790521@nixpkgs.nixlore.dev>
In-Reply-To: <167113@nixpkgs.nixlore.dev>
References: <167113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167113#issuecomment-1106790521
X-GitHub-Login: stepcut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this patch i was able to download the new beta,
```
diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
index e4c4c8dbf8a..5057d320a0d 100644
--- a/pkgs/applications/video/davinci-resolve/default.nix
+++ b/pkgs/applications/video/davinci-resolve/default.nix
@@ -18,12 +18,12 @@ rec {
   };
 
   beta = generic {
-    version = "17.0b10";
+    version = "18.0b1";
     pname = "davinci-resolve-beta";
-    downloadid = "12e3370b90704a3eb632574b67f51425";
+    downloadid = "26aedd5f70ae4045b9fdf795582bcf61";
     referid = "73eca88216ee485a86a44dfd53692c55";
     # I cant get past the download error.. still troubleshooting
-    outputHash = "0cxhvn2i6j0ji2wk3qwq3gc70vx3vfvh5hn81l7km9n9kfxbc0nd";
+    outputHash = "1qrw9g2agkklzqhgghjrwil3nrfjp5ng4zd2mpbks2qi3qrcwa3w";
   };
 
   studio = generic {

```
I did not change the `referid`, and it did not seem to matter.

Unfortunately, when I start davinci-resolve it runs for a few seconds and then pops up the crash handler. I don't even get the splash screen. I am not really sure what is wrong. Could it be related to this message in the `ResolveDebug.txt`

```
Cannot mix incompatible Qt library (5.15.3) with this library (5.15.2)
```

I have not gotten any version of DaVinci Resolve to work under NixOS. 17 crashes with the same error.

I was able to get Resolve 17.4.6 to run on my NixOS machine by using this docker container,

https://github.com/fat-tire/resolve

Which suggests my hardware configuration is fine and that the problem is an issue with libraries.
