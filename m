From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mathematica: 13.1.0 -> 13.2.0
Date: Sat, 31 Dec 2022 13:50:03 +0000
Message-ID: <207697.c1368218102@nixpkgs.nixlore.dev>
In-Reply-To: <207697@nixpkgs.nixlore.dev>
References: <207697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207697#issuecomment-1368218102
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the installer to the list is explained in the `requireFile`'s message, but how to get it's hash isn't, and I think that's where I fail. Here's what I ran:

```sh
nix-store --query --hash $(nix-store --add-fixed sha256 Mathematica_13.1.0_LINUX.sh)
```

And here's how I tried to install it:

```patch
diff --git i/pkgs/applications/science/math/mathematica/versions.nix w/pkgs/applications/science/math/mathematica/versions.nix
index 96e6805df8b..a17b1f4c299 100644
--- i/pkgs/applications/science/math/mathematica/versions.nix
+++ w/pkgs/applications/science/math/mathematica/versions.nix
@@ -15,6 +15,13 @@ let versions = [
     sha256 = "sha256-YRUvl2H9SwpwDZx04ugd7ZnK5G+t88bzAObXsGGVhk0=";
     installer = "Mathematica_13.2.0_BNDL_LINUX.sh";
   }
+  {
+    version = "13.1.0";
+    lang = "en";
+    language = "English";
+    sha256 = "06shx2d0qlyc2lj4agq3l70d7qqip1gabjf9hkdgm6mfycgznb4q";
+    installer = "Mathematica_13.1.0_LINUX.sh";
+  }
   {
     version = "13.1.0";
     lang = "en";
diff --git i/pkgs/top-level/all-packages.nix w/pkgs/top-level/all-packages.nix
index f75fb132dfb..d18d9b68caa 100644
--- i/pkgs/top-level/all-packages.nix
+++ w/pkgs/top-level/all-packages.nix
@@ -35816,6 +35816,10 @@ with pkgs;
   clmagma = callPackage ../development/libraries/science/math/clmagma { };
 
   mathematica = callPackage ../applications/science/math/mathematica { };
+  mathematica_my = mathematica.override { 
+    version = "13.1.0";
+    webdoc = true;
+  };
 
   mathematica-cuda = callPackage ../applications/science/math/mathematica {
     cudaSupport = true;
```
