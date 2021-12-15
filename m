From: "cw789" <789@c-w.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.hex: add comment how to obtain hash
Date: Wed, 15 Dec 2021 15:46:29 +0000
Message-ID: <150861.patch.574598547c03@nixpkgs.nixlore.dev>
In-Reply-To: <150861@nixpkgs.nixlore.dev>
References: <150861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150861/commits/574598547c03ebecfe14930174da1160725b4f52
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/hex/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/beam-modules/hex/default.nix b/pkgs/development/beam-modules/hex/default.nix
index c9e45c480610..6db362359f71 100644
--- a/pkgs/development/beam-modules/hex/default.nix
+++ b/pkgs/development/beam-modules/hex/default.nix
@@ -10,6 +10,10 @@ let
     pname = "hex";
     version = "1.0.1";
 
+    # How to obtain `sha256`:
+    # nix-prefetch-url --unpack https://github.com/hexpm/hex/archive/v${version}.tar.gz
+    # Optional convert to SRI hash:
+    # nix hash to-sri --type sha256 <hash>
     src = fetchFromGitHub {
       owner = "hexpm";
       repo = "hex";
