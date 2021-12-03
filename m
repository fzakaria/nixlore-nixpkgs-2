From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shellcheck: drop removeAttrs workaround for hydraPlatforms
Date: Fri, 03 Dec 2021 03:31:37 +0000
Message-ID: <148380.patch.2bf4869fd6f8@nixpkgs.nixlore.dev>
In-Reply-To: <148380@nixpkgs.nixlore.dev>
References: <148380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148380/commits/2bf4869fd6f8817e39cb2b38443efd71f91efd0e
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer necessary, resolved by 6496069ddaa38504450897831579b44798cab454
---
 pkgs/development/tools/shellcheck/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/tools/shellcheck/default.nix b/pkgs/development/tools/shellcheck/default.nix
index 13cfc93cfc67..e85b596607b1 100644
--- a/pkgs/development/tools/shellcheck/default.nix
+++ b/pkgs/development/tools/shellcheck/default.nix
@@ -21,9 +21,7 @@ let
     pname = "shellcheck";
     version = bin.version;
 
-    inherit (ShellCheck) src;
-
-    meta = builtins.removeAttrs ShellCheck.meta [ "hydraPlatforms" ];
+    inherit (ShellCheck) meta src;
 
     nativeBuildInputs = [ pandoc ];
 
