From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] step-ca: make reproducible
Date: Wed, 28 Jul 2021 13:43:58 +0000
Message-ID: <131821.patch.5f645dd53617@nixpkgs.nixlore.dev>
In-Reply-To: <131821@nixpkgs.nixlore.dev>
References: <131821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131821/commits/5f645dd536171d09496f6c723c7b93d3618ea2b3
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/step-ca/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/security/step-ca/default.nix b/pkgs/tools/security/step-ca/default.nix
index d733d12a480a..127e7e9805e6 100644
--- a/pkgs/tools/security/step-ca/default.nix
+++ b/pkgs/tools/security/step-ca/default.nix
@@ -22,6 +22,8 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-q5hwgx54ca9SwQfkLB5NKvon9o1Djb1Y5rXPKx3HQDU=";
 
+  buildFlagsArray = [ "-ldflags=-buildid=" ];
+
   nativeBuildInputs = lib.optionals hsmSupport [ pkg-config ];
 
   buildInputs =
