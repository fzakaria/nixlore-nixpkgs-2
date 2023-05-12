From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patchelf hook: propagate patchelf failure
Date: Fri, 12 May 2023 12:26:05 +0000
Message-ID: <231465.patch.778ac8a2d7e1@nixpkgs.nixlore.dev>
In-Reply-To: <231465@nixpkgs.nixlore.dev>
References: <231465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231465/commits/778ac8a2d7e1f8bcc4464ee8e07b88b96eb1b76f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise we could succeed while producing bad output (in pratice).
https://matrix.to/#/!RROtHmAaQIkiJzJZZE:nixos.org/$7P4dd-uuZHFp7pz-d82FGDrV2v4lWcxGcauEBPZ-CMs?via=nixos.org&via=matrix.org&via=nixos.dev
---
 pkgs/development/tools/misc/patchelf/setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/patchelf/setup-hook.sh b/pkgs/development/tools/misc/patchelf/setup-hook.sh
index 8f010a3f4d0b..59bca32efc39 100644
--- a/pkgs/development/tools/misc/patchelf/setup-hook.sh
+++ b/pkgs/development/tools/misc/patchelf/setup-hook.sh
@@ -15,6 +15,6 @@ patchELF() {
         if [[ "$i" =~ .build-id ]]; then continue; fi
         if ! isELF "$i"; then continue; fi
         echo "shrinking $i"
-        patchelf --shrink-rpath "$i" || true
+        patchelf --shrink-rpath "$i"
     done < <(find "$dir" -type f -print0)
 }
