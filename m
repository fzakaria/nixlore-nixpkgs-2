From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patsh: add comments explaining the patches
Date: Mon, 05 Dec 2022 20:03:32 +0000
Message-ID: <204676.patch.0284480527be@nixpkgs.nixlore.dev>
In-Reply-To: <204676@nixpkgs.nixlore.dev>
References: <204676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204676/commits/0284480527be8935b21600cf1cdfaf3d7274bfb6
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/patsh/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/misc/patsh/default.nix b/pkgs/development/tools/misc/patsh/default.nix
index e36ce7c884bd..63ec7ec1e5e5 100644
--- a/pkgs/development/tools/misc/patsh/default.nix
+++ b/pkgs/development/tools/misc/patsh/default.nix
@@ -7,6 +7,8 @@
 }:
 
 let
+  # copied from flake.nix
+  # tests require extra setup with nix
   custom = runCommand "custom" { } ''
     mkdir -p $out/bin
     touch $out/bin/{'foo$','foo"`'}
@@ -29,6 +31,7 @@ rustPlatform.buildRustPackage rec {
 
   checkInputs = [ custom ];
 
+  # see comment on `custom`
   postPatch = ''
     for file in tests/fixtures/*-expected.sh; do
       substituteInPlace $file \
