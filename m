From: "Raphael Megzari" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/38] Update pkgs/stdenv/generic/setup.sh: use [[ instead of [
Date: Tue, 22 Jun 2021 01:33:24 +0000
Message-ID: <127736.patch.aeb8f098484d@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736/commits/aeb8f098484d2350922f7a867fff08328b9077be
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/stdenv/generic/setup.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index b4b2f8ec41b5..13f9b0a53581 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -990,7 +990,7 @@ configurePhase() {
 
     if [ -f "$configureScript" ]; then
         # Add --disable-dependency-tracking to speed up some builds.
-        if [ -z "${dontAddDisableDepTrack:-}" ]; then
+        if [[ -z ${dontAddDisableDepTrack:-} ]]; then
             if grep -q dependency-tracking "$configureScript"; then
                 configureFlags="--disable-dependency-tracking $configureFlags"
             fi
