From: "Farid Zakaria" <farid.m.zakaria@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/build-support/mkshell/minimal.nix
Date: Wed, 04 Aug 2021 04:35:56 +0000
Message-ID: <132617.patch.d6a34c27a82d@nixpkgs.nixlore.dev>
In-Reply-To: <132617@nixpkgs.nixlore.dev>
References: <132617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132617/commits/d6a34c27a82dd5d0e52c6d3f47f1d20979d36bf8
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/build-support/mkshell/minimal.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/mkshell/minimal.nix b/pkgs/build-support/mkshell/minimal.nix
index 546138befe7a..b630a0aa22ee 100644
--- a/pkgs/build-support/mkshell/minimal.nix
+++ b/pkgs/build-support/mkshell/minimal.nix
@@ -15,11 +15,8 @@ derivation ({
 
   name = "minimal-nix-shell";
 
-  # What is the need for this reference to stdenv?
-  # Well Nix itself, checks to see if this attribute exists
-  # and sources the file.
-  # We will setup our nix-shell environment here and do things
-  # like clear the $PATH
+  # Nix checks if the stdenv attribute exists and sources that
+  # We use it here to setup the pure enviroment and do to clear envs like PATH
   # reference: https://github.com/NixOS/nix/blob/94ec9e47030c2a7280503d338f0dca7ad92811f5/src/nix-build/nix-build.cc#L494
   "stdenv" = writeTextFile rec {
     name = "setup";
