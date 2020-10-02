From: "Jeremy Schlatter" <jeremy@jeremyschlatter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] address code review comments
Date: Fri, 02 Oct 2020 04:19:10 +0000
Message-ID: <99353.patch.0efdbb1bc9c2@nixpkgs.nixlore.dev>
In-Reply-To: <99353@nixpkgs.nixlore.dev>
References: <99353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99353/commits/0efdbb1bc9c27b972b06ee3e06af0657376c43ea
X-GitHub-Login: jeremyschlatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/sandboxfs/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/sandboxfs/default.nix b/pkgs/tools/filesystems/sandboxfs/default.nix
index 09e76931351c..85677a53f43d 100644
--- a/pkgs/tools/filesystems/sandboxfs/default.nix
+++ b/pkgs/tools/filesystems/sandboxfs/default.nix
@@ -19,11 +19,13 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "sha256-k303TjWG+n+/ZMmko84KJtYb7swuQ1ZJOc4Vq6aOhX0=";
 
+  # Issue to add Cargo.lock upstream: https://github.com/bazelbuild/sandboxfs/pull/115
   cargoPatches = [ ./Cargo.lock.patch ];
 
-  buildInputs = [ fuse ];
   nativeBuildInputs = [ pkg-config installShellFiles ];
 
+  buildInputs = [ fuse ];
+
   postInstall = "installManPage man/sandboxfs.1";
 
   meta = with stdenv.lib; {
