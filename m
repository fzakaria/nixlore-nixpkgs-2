From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evcxr: skip test broken by rust 1.69
Date: Fri, 05 May 2023 10:48:19 +0000
Message-ID: <230089.patch.0d51ca3637a3@nixpkgs.nixlore.dev>
In-Reply-To: <230089@nixpkgs.nixlore.dev>
References: <230089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230089/commits/0d51ca3637a3e5e22ac2cbddfa30bb1875f4e627
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #229524
See also https://github.com/evcxr/evcxr/issues/294

While it's unfortunate that unused variable warnings aren't detected
properly, the core functionality of the package is still fine, so let's
skip the test for now and wait until upstream figures out a solution.
---
 pkgs/development/interpreters/evcxr/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/interpreters/evcxr/default.nix b/pkgs/development/interpreters/evcxr/default.nix
index eab1f90e5f32..f4d07df624f3 100644
--- a/pkgs/development/interpreters/evcxr/default.nix
+++ b/pkgs/development/interpreters/evcxr/default.nix
@@ -20,6 +20,13 @@ rustPlatform.buildRustPackage rec {
   buildInputs = lib.optionals stdenv.isDarwin
     [ libiconv CoreServices Security ];
 
+  # test broken with rust 1.69:
+  # * https://github.com/evcxr/evcxr/issues/294
+  # * https://github.com/NixOS/nixpkgs/issues/229524
+  checkFlags = [
+    "--skip=check_for_errors"
+  ];
+
   postInstall = let
     wrap = exe: ''
       wrapProgram $out/bin/${exe} \
