From: "puzzlewolf" <mail@nora.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sequoia: exclude tests for 'sequoia-store'
Date: Thu, 18 Jun 2020 17:53:19 +0000
Message-ID: <91056.patch.3e90c5c59fd6@nixpkgs.nixlore.dev>
In-Reply-To: <91056@nixpkgs.nixlore.dev>
References: <91056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91056/commits/3e90c5c59fd6bb3892ae53ae6bbfd3c3da8d1981
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests for 'sequoia-store' often error with 'Too many open filehandles'
on ofBorg and Hydra. Exclude them until a better solution
can be found.
---
 pkgs/tools/security/sequoia/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
index 1eb941e852e8..0700988adbde 100644
--- a/pkgs/tools/security/sequoia/default.nix
+++ b/pkgs/tools/security/sequoia/default.nix
@@ -56,6 +56,10 @@ rustPlatform.buildRustPackage rec {
 
   LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
 
+  # Please check if this is still needed when updating.
+  # Exlude tests for sequoia-store, they often error with 'Too many open files' Hydra.
+  CARGO_TEST_ARGS = " --all --exclude sequoia-store";
+
   postPatch = ''
     # otherwise, the check fails because we delete the `.git` in the unpack phase
     substituteInPlace openpgp-ffi/Makefile \
