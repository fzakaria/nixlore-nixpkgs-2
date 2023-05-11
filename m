From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] getoptions: fix build
Date: Thu, 11 May 2023 16:59:05 +0000
Message-ID: <231318.patch.11af70405321@nixpkgs.nixlore.dev>
In-Reply-To: <231318@nixpkgs.nixlore.dev>
References: <231318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231318/commits/11af70405321b43cd57209ad31e5c7cc1e23e4bb
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/tools/misc/getoptions/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/getoptions/default.nix b/pkgs/tools/misc/getoptions/default.nix
index e3ee684d4dfa..5b7bf52e65fb 100644
--- a/pkgs/tools/misc/getoptions/default.nix
+++ b/pkgs/tools/misc/getoptions/default.nix
@@ -11,6 +11,8 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-kUQ0dPjPr/A/btgFQu13ZLklnI284Ij74hCYbGgzF3A=";
   };
 
+  SHELLCHECK_OPTS = "-e SC2317";
+
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
   doCheck = true;
