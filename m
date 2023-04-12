From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chickenPackages_5.chickenEggs.opencl: unbreak on darwin
Date: Wed, 12 Apr 2023 10:38:57 +0000
Message-ID: <225878.patch.6b7f0fbe8a3f@nixpkgs.nixlore.dev>
In-Reply-To: <225878@nixpkgs.nixlore.dev>
References: <225878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225878/commits/6b7f0fbe8a3f670a046d411a335ed924bb8026db
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/5/overrides.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
index 4d46e6371d05..597cf6783c5e 100644
--- a/pkgs/development/compilers/chicken/5/overrides.nix
+++ b/pkgs/development/compilers/chicken/5/overrides.nix
@@ -44,9 +44,8 @@ in {
   mdh = old: (brokenOnDarwin old) // (addToBuildInputs pkgs.pcre old);
   nanomsg = addToBuildInputs pkgs.nanomsg;
   ncurses = addToBuildInputsWithPkgConfig [ pkgs.ncurses ];
-  opencl = old:
-    (brokenOnDarwin old)
-    // (addToBuildInputs [ pkgs.opencl-headers pkgs.ocl-icd ] old);
+  opencl = addToBuildInputs ([ pkgs.opencl-headers pkgs.ocl-icd ]
+    ++ lib.optionals stdenv.isDarwin [ pkgs.darwin.apple_sdk.frameworks.OpenCL ]);
   opengl = old:
     (brokenOnDarwin old)
     // (addToBuildInputsWithPkgConfig [ pkgs.libGL pkgs.libGLU ] old);
