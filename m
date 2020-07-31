From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] cargo-deny: Disable tests
Date: Fri, 31 Jul 2020 18:50:02 +0000
Message-ID: <94367.patch.4b987925cfa1@nixpkgs.nixlore.dev>
In-Reply-To: <94367@nixpkgs.nixlore.dev>
References: <94367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94367/commits/4b987925cfa14a8230104bd42c68bc845dd62211
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because nobody told me how to add the missing cargo-metadata command to
the test environment and the PR for updating this package is almost
half a year old, disable tests now.

Hopefully someone will step up and fix this, but I doubt it.

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/development/tools/rust/cargo-deny/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/rust/cargo-deny/default.nix b/pkgs/development/tools/rust/cargo-deny/default.nix
index c27805418d5a..63aadf4f1fcb 100644
--- a/pkgs/development/tools/rust/cargo-deny/default.nix
+++ b/pkgs/development/tools/rust/cargo-deny/default.nix
@@ -18,6 +18,8 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "1d5vh6cifkvqxmbgc2z9259q8879fjw016z959hfivv38rragqbr";
 
+  doCheck = false;
+
   nativeBuildInputs = [ perl pkgconfig ];
 
   buildInputs = [ openssl  ]
