From: "Greizgh" <greizgh@ephax.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [doc] fix shell.nix
Date: Mon, 18 Jan 2021 19:50:32 +0000
Message-ID: <109816.patch.56031552f481@nixpkgs.nixlore.dev>
In-Reply-To: <109816@nixpkgs.nixlore.dev>
References: <109816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109816/commits/56031552f481a8773b9316ef6a467fa9b07b3d76
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/shell.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/doc/shell.nix b/doc/shell.nix
index 8ac2019f9d66..5fa2b4424899 100644
--- a/doc/shell.nix
+++ b/doc/shell.nix
@@ -1,5 +1,3 @@
-{ pkgs ? import ../. {} }:
-(import ./default.nix {}).overrideAttrs (x: {
-  buildInputs = x.buildInputs ++ [ pkgs.xmloscopy pkgs.ruby ];
-
-})
+{ pkgs ? import ../. { } }:
+(import ./default.nix { }).overrideAttrs
+(x: { buildInputs = (x.buildInputs or [ ]) ++ [ pkgs.xmloscopy pkgs.ruby ]; })
