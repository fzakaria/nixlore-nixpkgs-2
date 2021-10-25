From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/35] stdenv: unpackPhase: add nullglob
Date: Mon, 25 Oct 2021 13:45:11 +0000
Message-ID: <142860.patch.c25a24ac2a75@nixpkgs.nixlore.dev>
In-Reply-To: <142860@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860/commits/c25a24ac2a759cc1a57b210ff7dc2c7fc668cab2
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 1534bb5be3d2..f019dcee59ca 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -902,11 +902,15 @@ unpackPhase() {
     # directory, then look below which directory got added.  Yeah,
     # it's rather hacky.
     local dirsBefore=""
+    shopt -u failglob
+    shopt -s nullglob
     for i in *; do
         if [ -d "$i" ]; then
             dirsBefore="$dirsBefore $i "
         fi
     done
+    shopt -u nullglob
+    shopt -s failglob
 
     # Unpack all source archives.
     for i in $srcs; do
