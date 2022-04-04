From: "Joshua Campbell" <me@joshuadcampbell.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] studio
Date: Mon, 04 Apr 2022 02:08:22 +0000
Message-ID: <167113.patch.612aa9dc284a@nixpkgs.nixlore.dev>
In-Reply-To: <167113@nixpkgs.nixlore.dev>
References: <167113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167113/commits/612aa9dc284abc048a454df2030aebde8bbb3ae8
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/davinci-resolve/default.nix | 10 +++++++++-
 pkgs/top-level/all-packages.nix                     |  1 +
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
index fcc1c8c1974d..e4c4c8dbf8aa 100644
--- a/pkgs/applications/video/davinci-resolve/default.nix
+++ b/pkgs/applications/video/davinci-resolve/default.nix
@@ -6,7 +6,6 @@ let
       imported = import ./generic.nix args;
     in
     callPackage imported { };
-
 in
 rec {
 
@@ -23,7 +22,16 @@ rec {
     pname = "davinci-resolve-beta";
     downloadid = "12e3370b90704a3eb632574b67f51425";
     referid = "73eca88216ee485a86a44dfd53692c55";
+    # I cant get past the download error.. still troubleshooting
     outputHash = "0cxhvn2i6j0ji2wk3qwq3gc70vx3vfvh5hn81l7km9n9kfxbc0nd";
   };
 
+  studio = generic {
+    version = "17.4.6";
+    pname = "davinci-resolve-studio";
+    downloadid = "34023b93d9f64d03aaf7654e2cbbb727";
+    referid = "acf4e4c3c28040cca505e69a365d42a0";
+    outputHash = "17rayma68r4niympk6xp2n06n5gq76vmr5id278wi1cm7pc3fm47";
+  };
+
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2824a159d4cd..53ca7f8453e4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1119,6 +1119,7 @@ with pkgs;
 
   davinci-resolve = davinci-resolvePackages.stable;
   davinci-resolve-beta = davinci-resolvePackages.beta;
+  davinci-resolve-studio = davinci-resolvePackages.studio;
 
   gamemode = callPackage ../tools/games/gamemode {
     libgamemode32 = pkgsi686Linux.gamemode.lib;
