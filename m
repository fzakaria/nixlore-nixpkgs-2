From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] desktopToDarwinBundle: Implement %c Exec field code
Date: Mon, 21 Mar 2022 14:19:06 +0000
Message-ID: <165112.patch.4dc94e1489fd@nixpkgs.nixlore.dev>
In-Reply-To: <165112@nixpkgs.nixlore.dev>
References: <165112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165112/commits/4dc94e1489fd7045e4b898996cecfbf28ed87ab3
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
index 7ce6c5c82b73..5b8a4d0e90fb 100644
--- a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
+++ b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
@@ -175,7 +175,8 @@ processExecFieldCodes() {
   local -r file=$1
   local -r execRaw=$(getDesktopParam "${file}" "Exec")
   local -r execNoK="${execRaw/\%k/${file}}"
-  local -r exec="${execNoK// %[fFuUic]}"
+  local -r execNoKC="${execNoK/\%c/$(getDesktopParam "${file}" "Name")}"
+  local -r exec="${execNoKC// %[fFuUi]}"
   if [[ "$exec" != "$execRaw" ]]; then
     echo 1>&2 "desktopToDarwinBundle: Application bundles do not understand desktop entry field codes. Changed '$execRaw' to '$exec'."
   fi
