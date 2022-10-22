From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gurk-rs: fix build on aarch64
Date: Sat, 22 Oct 2022 15:38:43 +0000
Message-ID: <197239.patch.956fe3b339ae@nixpkgs.nixlore.dev>
In-Reply-To: <197239@nixpkgs.nixlore.dev>
References: <197239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197239/commits/956fe3b339ae025b4e20ce7c0e5ccff57ff16e20
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/gurk-rs/default.nix         | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix b/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix
index 8736d6bd2a59..e518590a9167 100644
--- a/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix
+++ b/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix
@@ -16,6 +16,10 @@ rustPlatform.buildRustPackage rec {
     sha256 = "sha256-CEsnZ0V85eOH+bjtico5yo9kS6eMT7Dx3H6wiDUjQm4=";
   };
 
+  postPatch = ''
+    rm .cargo/config.toml
+  '';
+
   cargoHash = "sha256-z+2G/hD1zYOoJrYFB0eEP6y9MoV2OfdkJVt6je94EkU=";
   buildInputs = [ protobuf ];
 
