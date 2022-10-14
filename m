From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] build-dotnet-module: don't end with exit code 1 when update was sucessfull
Date: Fri, 14 Oct 2022 22:10:39 +0000
Message-ID: <196057.patch.0f386859f50c@nixpkgs.nixlore.dev>
In-Reply-To: <196057@nixpkgs.nixlore.dev>
References: <196057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196057/commits/0f386859f50c843c8e10a0ba1f3a6b9aa5d9a186
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

otherwise scripts might end prematurely
---
 pkgs/build-support/dotnet/build-dotnet-module/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index 5a465b48c1d7..5e8d76defe76 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -204,7 +204,9 @@ stdenvNoCC.mkDerivation (args // {
             fi
 
             # Since mktemp is used this will be empty if the script didnt succesfully complete
-            ! test -s "$depsFile" && rm -rf "$depsFile"
+            if ! test -s "$depsFile"; then
+              rm -rf "$depsFile"
+            fi
         }
 
         trap exitTrap EXIT INT TERM
