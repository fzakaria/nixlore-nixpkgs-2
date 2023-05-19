From: "squalus" <squalus@squalus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tio: fix cross compile
Date: Fri, 19 May 2023 03:48:47 +0000
Message-ID: <232745.patch.c613b82a0dd3@nixpkgs.nixlore.dev>
In-Reply-To: <232745@nixpkgs.nixlore.dev>
References: <232745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232745/commits/c613b82a0dd3c6a14a021a56b8b071a7c6e6e545
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tio/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/tio/default.nix b/pkgs/tools/misc/tio/default.nix
index 6c8afceb7ce7..b72c17d2faef 100644
--- a/pkgs/tools/misc/tio/default.nix
+++ b/pkgs/tools/misc/tio/default.nix
@@ -11,7 +11,11 @@ stdenv.mkDerivation rec {
     hash = "sha256-7mVLfzguQ7eNIFTJMLJyoM+/pveGO88j2JUEOqvnqvk=";
   };
 
-  nativeBuildInputs = [ meson ninja pkg-config inih bash-completion ];
+  strictDeps = true;
+
+  buildInputs = [ inih ];
+
+  nativeBuildInputs = [ meson ninja pkg-config bash-completion ];
 
   meta = with lib; {
     description = "Serial console TTY";
