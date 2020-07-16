From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripgrep-all: fix build
Date: Thu, 16 Jul 2020 11:59:20 +0000
Message-ID: <93247.patch.bf1ab90e9b12@nixpkgs.nixlore.dev>
In-Reply-To: <93247@nixpkgs.nixlore.dev>
References: <93247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93247/commits/bf1ab90e9b1220816d4b44d11ffaf544fb3e3398
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/ripgrep-all/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/text/ripgrep-all/default.nix b/pkgs/tools/text/ripgrep-all/default.nix
index 97d3f8960d93..9e31a4521ef5 100644
--- a/pkgs/tools/text/ripgrep-all/default.nix
+++ b/pkgs/tools/text/ripgrep-all/default.nix
@@ -22,6 +22,8 @@ rustPlatform.buildRustPackage rec {
       --prefix PATH ":" "${lib.makeBinPath [ ffmpeg_3 pandoc poppler_utils ripgrep imagemagick tesseract ]}"
   '';
 
+  checkType = "debug";
+
   # Use upstream's example data to run a couple of queries to ensure the dependencies
   # for all of the adapters are available.
   installCheckPhase = ''
