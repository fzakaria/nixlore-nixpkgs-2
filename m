From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ast-grep: fix build on aarch64-linux
Date: Fri, 19 May 2023 15:21:36 +0000
Message-ID: <232849.patch.6b296fbcf2fe@nixpkgs.nixlore.dev>
In-Reply-To: <232849@nixpkgs.nixlore.dev>
References: <232849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232849/commits/6b296fbcf2fed22c85aaf555e81a21c3399f75f4
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/ast-grep/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/misc/ast-grep/default.nix b/pkgs/development/tools/misc/ast-grep/default.nix
index 2cad8d017d7a..caed883531d1 100644
--- a/pkgs/development/tools/misc/ast-grep/default.nix
+++ b/pkgs/development/tools/misc/ast-grep/default.nix
@@ -15,6 +15,11 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-ed6hc7MIo/Hu1JY7yy6dYHbaTZ9S+T0dh/2H3sTT52Y=";
 
+  # error: linker `aarch64-linux-gnu-gcc` not found
+  postPatch = ''
+    rm .cargo/config.toml
+  '';
+
   meta = with lib; {
     mainProgram = "sg";
     description = "A fast and polyglot tool for code searching, linting, rewriting at large scale";
