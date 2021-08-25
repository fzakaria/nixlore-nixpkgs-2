From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] step-ca: make reproducible
Date: Wed, 25 Aug 2021 19:25:36 +0000
Message-ID: <135696.patch.959cd8bd4481@nixpkgs.nixlore.dev>
In-Reply-To: <135696@nixpkgs.nixlore.dev>
References: <135696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135696/commits/959cd8bd44811bd6b8475e2b9555b7fd7ebf45fa
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5f645dd536171d09496f6c723c7b93d3618ea2b3)
---
 pkgs/tools/security/step-ca/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/security/step-ca/default.nix b/pkgs/tools/security/step-ca/default.nix
index 46b119fbb830..63291946e38c 100644
--- a/pkgs/tools/security/step-ca/default.nix
+++ b/pkgs/tools/security/step-ca/default.nix
@@ -22,6 +22,8 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-cFuLW0qkI/l/TvYwQZA2bLlWYjs1hdbQJ5jU7xiuFZI=";
 
+  buildFlagsArray = [ "-ldflags=-buildid=" ];
+
   nativeBuildInputs = lib.optionals hsmSupport [ pkg-config ];
 
   buildInputs =
