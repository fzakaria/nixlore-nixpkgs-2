From: "Ted Reed" <ted.reed@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acme-client: build with gcc
Date: Fri, 11 Sep 2020 05:09:25 +0000
Message-ID: <97734.patch.e45ddaeddfbf@nixpkgs.nixlore.dev>
In-Reply-To: <97734@nixpkgs.nixlore.dev>
References: <97734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97734/commits/e45ddaeddfbf6dabeffa0c5db8a4357807fe8c44
X-GitHub-Login: treed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

acme-client fails to build with clang, which breaks the build on darwin.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30889e14d570..d62a47252ce0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -619,7 +619,7 @@ in
 
   aescrypt = callPackage ../tools/misc/aescrypt { };
 
-  acme-client = callPackage ../tools/networking/acme-client { inherit (darwin) apple_sdk; };
+  acme-client = callPackage ../tools/networking/acme-client { inherit (darwin) apple_sdk; stdenv = gccStdenv; };
 
   amass = callPackage ../tools/networking/amass { };
 
