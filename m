From: "Daniel Fullmer" <danielrf12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cudnn: fix source fetching
Date: Fri, 13 May 2022 01:18:08 +0000
Message-ID: <172786.patch.75efb8267438@nixpkgs.nixlore.dev>
In-Reply-To: <172786@nixpkgs.nixlore.dev>
References: <172786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172786/commits/75efb8267438dd0788cef7573bb70e808a7b98f4
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, cudaPackages_10_0.cudnn.src does not build, because passing
`hash = null;` to fetchurl causes it to try to fetch in the sandbox,
where it does not have internet access.
---
 pkgs/development/libraries/science/math/cudnn/generic.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
index 1e9bac5efed2..a8a5ef084faf 100644
--- a/pkgs/development/libraries/science/math/cudnn/generic.nix
+++ b/pkgs/development/libraries/science/math/cudnn/generic.nix
@@ -21,12 +21,12 @@
 
 { fullVersion
 , url
-, hash ? null
-, sha256 ? null
+, hash ? ""
+, sha256 ? ""
 , supportedCudaVersions ? [ ]
 }:
 
-assert (hash != null) || (sha256 != null);
+assert (hash != "") || (sha256 != "");
 
 assert useCudatoolkitRunfile || (libcublas != null);
 
