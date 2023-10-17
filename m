From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immich: init at 1.79.1
Date: Tue, 17 Oct 2023 16:45:17 +0000
Message-ID: <244803.c1766797878@nixpkgs.nixlore.dev>
In-Reply-To: <244803@nixpkgs.nixlore.dev>
References: <244803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244803#issuecomment-1766797878
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Warning I've tried updating this to v1.79.1, but ran into issues with the server's updated sharp dependency, which now tries to download stuff at install time which is prohibited by the sandbox. Since this is done in the dependency download step in `buildNpmPackage`, there is no easy workaround at this time. (Or at least none that I am aware of).
>
> I'll have to revisit this later. If you know a workaround, please let me know.

One thing that can be done is to pin (by overriding) the version of libvips to **exactly** the version it wants, something like this should work:
```nix
vips' = pkgs.vips.overrideAttrs (_: rec {
  version = "8.14.5";
  src = pkgs.fetchFromGitHub {
    owner = "libvips";
    repo = "libvips";
    rev = "v${version}";
    hash = "sha256-TzuXYKzTSptYb1fLOFzfsvsN4NWsmNfB6LUPVpaeEAg=";
    # Remove unicode file names which leads to different checksums on HFS+
    # vs. other filesystems because of unicode normalisation.
    postFetch = ''
      rm -r $out/test/test-suite/images/
    '';
  };
});
```
IMHO completely insane that libvips tries to download something during build time.

Edit: Can confirm that the following patch lets the current branch build again, just tried it:
```diff
diff --git a/pkgs/servers/immich/default.nix b/pkgs/servers/immich/default.nix
index 3c2b14f4bbbd..e9b3284b8ba0 100644
--- a/pkgs/servers/immich/default.nix
+++ b/pkgs/servers/immich/default.nix
@@ -230,6 +230,21 @@ let
       inherit python;
     };
   };
+
+  vips' = vips.overrideAttrs (_: rec {
+    version = "8.14.5";
+    src = pkgs.fetchFromGitHub {
+      owner = "libvips";
+      repo = "libvips";
+      rev = "v${version}";
+      hash = "sha256-fG3DTP+3pO7sbqR/H9egJHU3cLKPU4Jad6qxcQ9evNw=";
+      # Remove unicode file names which leads to different checksums on HFS+
+      # vs. other filesystems because of unicode normalisation.
+      postFetch = ''
+        rm -r $out/test/test-suite/images/
+      '';
+    };
+  });
 in
 buildNpmPackage' {
   pname = "immich";
@@ -247,7 +262,7 @@ buildNpmPackage' {
     ffmpeg
     imagemagick
     libraw
-    vips # Required for sharp
+    vips' # Required for sharp
   ];
 
   # Required because vips tries to write to the cache dir

```
