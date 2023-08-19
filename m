From: "Yt" <happysalada@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] Update pkgs/development/python-modules/paddlepaddle/default.nix
Date: Sat, 19 Aug 2023 06:13:30 +0000
Message-ID: <250115.patch.725093ad3ea3@nixpkgs.nixlore.dev>
In-Reply-To: <250115@nixpkgs.nixlore.dev>
References: <250115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250115/commits/725093ad3ea3f6ef767fd4bf3b89745faa8ba63e
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/development/python-modules/paddlepaddle/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
index c070932154a1..fd2eb58af96c 100644
--- a/pkgs/development/python-modules/paddlepaddle/default.nix
+++ b/pkgs/development/python-modules/paddlepaddle/default.nix
@@ -22,7 +22,7 @@
 }:
 
 let
-  pname = "paddlepaddle${if cudaSupport then "_gpu" else ""}";
+  pname = "paddlepaddle" + lib.optionalString cudaSupport "-gpu";
   version = "2.5.0";
   format = "wheel";
   pyShortVersion = "cp${builtins.replaceStrings ["."] [""] python.pythonVersion}";
