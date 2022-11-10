From: "Claudio Bley" <claudio.bley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buf: Add patch to make TestCyclicImport deterministic
Date: Thu, 10 Nov 2022 11:42:24 +0000
Message-ID: <200518.patch.7a45af06a20c@nixpkgs.nixlore.dev>
In-Reply-To: <200518@nixpkgs.nixlore.dev>
References: <200518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200518/commits/7a45af06a20c8390bf88d3ac005e49dc35a0b080
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test were failing on hydra, and this was fixed upstream.
---
 pkgs/development/tools/buf/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/tools/buf/default.nix b/pkgs/development/tools/buf/default.nix
index 28e568338567..4254d0f1bd01 100644
--- a/pkgs/development/tools/buf/default.nix
+++ b/pkgs/development/tools/buf/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
+, fetchpatch
 , protobuf
 , git
 , testers
@@ -29,6 +30,11 @@ buildGoModule rec {
     # Remove reliance of tests on file protocol which is disabled in git by default now
     # Rebased upstream change https://github.com/bufbuild/buf/commit/bcaa77f8bbb8f6c198154c7c8d53596da4506dab
     ./buf-tests-dont-use-file-transport.patch
+    # Make TestCyclicImport tests deterministic (see https://github.com/bufbuild/buf/pull/1551)
+    (fetchpatch {
+      url = "https://github.com/bufbuild/buf/commit/75b5ef4c84f5953002dff95a1c66cb82b0e3b06f.patch";
+      sha256 = "sha256-pKF3VXkzttsTTT2r/Z37ug9nnu8gRdkfmv/aTOhAJpw=";
+    })
   ];
 
   nativeBuildInputs = [ installShellFiles ];
