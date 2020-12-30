From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] stdenv/native: get bash from /usr/local/bin/bash on darwin
Date: Wed, 30 Dec 2020 21:38:10 +0000
Message-ID: <107995.patch.23ed4f76900d@nixpkgs.nixlore.dev>
In-Reply-To: <107995@nixpkgs.nixlore.dev>
References: <107995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107995/commits/23ed4f76900dac3aa35d418a63ac03c993d8b54a
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bash in /bin/bash is too old (3.2.57) to run setup.sh correctly.
Native tools users need at least Bash 4 to use Nixpkgs.
---
 pkgs/stdenv/native/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/native/default.nix b/pkgs/stdenv/native/default.nix
index b79b81253ad5..e7d9d8c2fdc9 100644
--- a/pkgs/stdenv/native/default.nix
+++ b/pkgs/stdenv/native/default.nix
@@ -8,7 +8,9 @@ let
   inherit (localSystem) system;
 
   shell =
-    if system == "i686-freebsd" || system == "x86_64-freebsd" then "/usr/local/bin/bash"
+    if system == "i686-freebsd" || system == "x86_64-freebsd" ||
+       # bash 3.x is too old on darwin systems, so we need an externally installed one (at least bash 4)
+       system == "x86_64-darwin" || system == "aarch64-darwin" then "/usr/local/bin/bash"
     else "/bin/bash";
 
   path =
