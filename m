From: "Nick Bathum" <nickbathum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/lib/make-disk-image: expose memSize parameter
Date: Fri, 24 Feb 2023 16:02:19 +0000
Message-ID: <218043.patch.59462da91769@nixpkgs.nixlore.dev>
In-Reply-To: <218043@nixpkgs.nixlore.dev>
References: <218043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218043/commits/59462da91769ff9d089a753a26ba77387349441d
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generating large disk images can fail from out-of-memory in vm-run.
---
 doc/builders/images/makediskimage.section.md | 1 +
 nixos/lib/make-disk-image.nix                | 5 ++++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/doc/builders/images/makediskimage.section.md b/doc/builders/images/makediskimage.section.md
index 833a6461e57b..c4566e753108 100644
--- a/doc/builders/images/makediskimage.section.md
+++ b/doc/builders/images/makediskimage.section.md
@@ -101,6 +101,7 @@ in
     diskSize = "auto";
     additionalSpace = "0M"; # Defaults to 512M.
     copyChannel = false;
+    memSize = 2048; # Qemu VM memory size in megabytes. Defaults to 1024M.
   }
 ```
 
diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index 365fc1f03a5b..d641d1289fe4 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -154,6 +154,9 @@ To solve this, you can run `fdisk -l $image` and generate `dd if=$image of=$imag
 , # Shell code executed after the VM has finished.
   postVM ? ""
 
+, # Guest memory size
+  memSize ? 1024
+
 , # Copy the contents of the Nix store to the root of the image and
   # skip further setup. Incompatible with `contents`,
   # `installBootLoader` and `configFile`.
@@ -525,7 +528,7 @@ let format' = format; in let
           "-drive if=pflash,format=raw,unit=1,file=$efiVars"
         ]
       );
-      memSize = 1024;
+      inherit memSize;
     } ''
       export PATH=${binPath}:$PATH
 
