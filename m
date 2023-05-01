From: "Jack Leightcap" <jack@leightcap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] verilog-12.0: installCheckPhase on supported arch
Date: Mon, 01 May 2023 20:48:30 +0000
Message-ID: <229364.patch.4fdd191d6572@nixpkgs.nixlore.dev>
In-Reply-To: <229364@nixpkgs.nixlore.dev>
References: <229364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229364/commits/4fdd191d657239832938a58cf008f4f3f1e28f05
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jack Leightcap <jack@leightcap.com>
---
 pkgs/applications/science/electronics/verilog/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/verilog/default.nix b/pkgs/applications/science/electronics/verilog/default.nix
index bf55ec982ca5..0a93759947d7 100644
--- a/pkgs/applications/science/electronics/verilog/default.nix
+++ b/pkgs/applications/science/electronics/verilog/default.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
   # (see https://github.com/steveicarus/iverilog/issues/917)
   # so disable the full suite for now.
   doCheck = true;
-  doInstallCheck = false;
+  doInstallCheck = !stdenv.isAarch64;
 
   nativeInstallCheckInputs = [
     perl
