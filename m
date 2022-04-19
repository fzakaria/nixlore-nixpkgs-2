From: "Infinidoge" <infinidoge@doge-inc.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dotnet: set meta.mainProgram = "dotnet"
Date: Tue, 19 Apr 2022 23:03:44 +0000
Message-ID: <169371.patch.9db4b26d2292@nixpkgs.nixlore.dev>
In-Reply-To: <169371@nixpkgs.nixlore.dev>
References: <169371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169371/commits/9db4b26d229268dafad0b29617cb959c24fdd401
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows for using `nix run` with the `dotnetCorePackages`.
---
 pkgs/development/compilers/dotnet/build-dotnet.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
index bfc2ab7f9b05..91b1eb39d57d 100644
--- a/pkgs/development/compilers/dotnet/build-dotnet.nix
+++ b/pkgs/development/compilers/dotnet/build-dotnet.nix
@@ -92,5 +92,6 @@ in stdenv.mkDerivation rec {
     platforms = builtins.attrNames srcs;
     maintainers = with maintainers; [ kuznero ];
     license = licenses.mit;
+    mainProgram = "dotnet";
   };
 }
