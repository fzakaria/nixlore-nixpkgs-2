From: "Vikram Narayanan" <vikram186@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pcm: enable parallel build
Date: Tue, 02 Nov 2021 01:15:03 +0000
Message-ID: <144175.patch.c3c251d26e0b@nixpkgs.nixlore.dev>
In-Reply-To: <144175@nixpkgs.nixlore.dev>
References: <144175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144175/commits/c3c251d26e0b4dbdf41fb5358708403d542f2b2f
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/pcm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/pcm/default.nix b/pkgs/os-specific/linux/pcm/default.nix
index 079fcff7a946..06c34b9eb2af 100644
--- a/pkgs/os-specific/linux/pcm/default.nix
+++ b/pkgs/os-specific/linux/pcm/default.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-YcTsC1ceCXKALroyZtgRYpqK3ysJhgzRJ8fBiCx7CCM=";
   };
 
+  enableParallelBuilding = true;
+
   installPhase = ''
     mkdir -p $out/bin
     cp pcm*.x $out/bin
