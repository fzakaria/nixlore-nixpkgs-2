From: "Raphael Megzari" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/38] Update pkgs/stdenv/generic/setup.sh:use [[ instead of [
Date: Tue, 22 Jun 2021 01:33:25 +0000
Message-ID: <127736.patch.b39d47963152@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736/commits/b39d47963152e51b267f9217b4d6e1dd9fcd05cc
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/stdenv/generic/setup.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 13f9b0a53581..5eff0b3475ee 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -997,7 +997,7 @@ configurePhase() {
         fi
 
         # By default, disable static builds.
-        if [ -z "${dontDisableStatic:-}" ]; then
+        if [[ -z ${dontDisableStatic:-} ]]; then
             if grep -q enable-static "$configureScript"; then
                 configureFlags="--disable-static $configureFlags"
             fi
