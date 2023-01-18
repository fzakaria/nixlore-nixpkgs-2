From: =?utf-8?q?Maximilian_G=C3=BCntner?= <code@mguentner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prisma-engines: add git to nativeBuildInputs
Date: Wed, 18 Jan 2023 16:19:30 +0000
Message-ID: <211421.patch.b9edcfc289d0@nixpkgs.nixlore.dev>
In-Reply-To: <211421@nixpkgs.nixlore.dev>
References: <211421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211421/commits/b9edcfc289d07de8e6c8c0d24aa31b2311ef9f7d
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

several dependencies invoke `git` to get the current head / revision
Example:

https://github.com/prisma/prisma-engines/blob/main/prisma-fmt/build.rs#L4
---
 pkgs/development/tools/database/prisma-engines/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
index a811426a6d21..a154fd121882 100644
--- a/pkgs/development/tools/database/prisma-engines/default.nix
+++ b/pkgs/development/tools/database/prisma-engines/default.nix
@@ -3,6 +3,7 @@
 , Security
 , openssl
 , pkg-config
+, git
 , protobuf
 , rustPlatform
 , stdenv
@@ -27,7 +28,7 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "sha256-CQFTO43/b0ymYtnAtvySrp8cOF7rRdzY8mvcYTiiUp0=";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [ pkg-config git ];
 
   buildInputs = [
     openssl
