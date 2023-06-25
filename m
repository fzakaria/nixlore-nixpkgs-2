From: "Matej Cotman" <matej@matejc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lemmy-server: write version to file
Date: Sun, 25 Jun 2023 04:38:31 +0000
Message-ID: <239690.patch.cab051862741@nixpkgs.nixlore.dev>
In-Reply-To: <239690@nixpkgs.nixlore.dev>
References: <239690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239690/commits/cab051862741856ec0913747c74ca6d8e12b0e86
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/lemmy/server.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/web-apps/lemmy/server.nix b/pkgs/servers/web-apps/lemmy/server.nix
index c5c9924779e1..d37e18224a77 100644
--- a/pkgs/servers/web-apps/lemmy/server.nix
+++ b/pkgs/servers/web-apps/lemmy/server.nix
@@ -31,6 +31,10 @@ rustPlatform.buildRustPackage rec {
     ./tokio-macros.patch
   ];
 
+  preConfigure = ''
+    echo 'pub const VERSION: &str = "${version}";' > crates/utils/src/version.rs
+  '';
+
   cargoSha256 = pinData.serverCargoSha256;
 
   buildInputs = [ postgresql ]
