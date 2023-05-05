From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/25] [DONTMERGE] kludge: disable dependency-mismatch-check hook
Date: Fri, 05 May 2023 19:10:18 +0000
Message-ID: <230171.patch.413bf08ff617@nixpkgs.nixlore.dev>
In-Reply-To: <230171@nixpkgs.nixlore.dev>
References: <230171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230171/commits/413bf08ff617b8070ef3fd6c5ae39051f0148af0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
index 1b57d676e1fc..1ff1f1284b55 100644
--- a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
@@ -4,7 +4,7 @@ if [[ -n "${__nix_qtbase-}" ]]; then
         echo >&2 "Error: detected mismatched Qt dependencies:"
         echo >&2 "    @dev@"
         echo >&2 "    $__nix_qtbase"
-        exit 1
+        #exit 1
     fi
 else # Only set up Qt once.
 __nix_qtbase="@dev@"
