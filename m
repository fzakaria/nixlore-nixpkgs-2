From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] github-runner: adapt to latest lttng-ust
Date: Thu, 09 Sep 2021 07:40:25 +0000
Message-ID: <137162.patch.364426a01d22@nixpkgs.nixlore.dev>
In-Reply-To: <137162@nixpkgs.nixlore.dev>
References: <137162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137162/commits/364426a01d22acab4734ffb2914552298a35c954
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref: ab2501bd171f2c930ebd3f3bf6b6a1a228477a08
(cherry picked from commit 1614fc6eb63d012b704cbb34b9c53c823d51c32c)
---
 .../tools/continuous-integration/github-runner/default.nix    | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/continuous-integration/github-runner/default.nix b/pkgs/development/tools/continuous-integration/github-runner/default.nix
index 3cfd7d6015a0..b7da1970da2b 100644
--- a/pkgs/development/tools/continuous-integration/github-runner/default.nix
+++ b/pkgs/development/tools/continuous-integration/github-runner/default.nix
@@ -237,6 +237,10 @@ stdenv.mkDerivation rec {
   # Stripping breaks the binaries
   dontStrip = true;
 
+  preFixup = ''
+    patchelf --replace-needed liblttng-ust.so.0 liblttng-ust.so $out/lib/libcoreclrtraceptprovider.so
+  '';
+
   postFixup = ''
     fix_rpath() {
       patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/lib/$1
