From: "Rien Maertens" <rien.maertens@posteo.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rage: skip check if not x86
Date: Sun, 31 Jan 2021 20:43:39 +0000
Message-ID: <111494.patch.aa86e0a7ae80@nixpkgs.nixlore.dev>
In-Reply-To: <111494@nixpkgs.nixlore.dev>
References: <111494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111494/commits/aa86e0a7ae8079e7ba269f4556b0a5e3e843ff7c
X-GitHub-Login: rien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rage has a dev-dependency which uses x86-only assembly and thus fails
when performing the check phase. This sets `doCheck = false` for systems
which are not x86.
---
 pkgs/tools/security/rage/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/security/rage/default.nix b/pkgs/tools/security/rage/default.nix
index 69ea8c0f9c2c..54ceb59a9c7e 100644
--- a/pkgs/tools/security/rage/default.nix
+++ b/pkgs/tools/security/rage/default.nix
@@ -21,6 +21,9 @@ rustPlatform.buildRustPackage rec {
     Security
   ];
 
+  # cargo test has an x86-only dependency
+  doCheck = stdenv.hostPlatform.isx86;
+
   postBuild = ''
     cargo run --example generate-docs
     cargo run --example generate-completions
