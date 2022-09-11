From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] dotnet-sdk: use lib.attrNames
Date: Sun, 11 Sep 2022 15:50:17 +0000
Message-ID: <190803.patch.f06519bd9700@nixpkgs.nixlore.dev>
In-Reply-To: <190803@nixpkgs.nixlore.dev>
References: <190803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190803/commits/f06519bd9700d7300607baa5fa3701b00ed701b3
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/build-dotnet.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
index 91b02f527d00..75d1be9deede 100644
--- a/pkgs/development/compilers/dotnet/build-dotnet.nix
+++ b/pkgs/development/compilers/dotnet/build-dotnet.nix
@@ -148,6 +148,6 @@ stdenv.mkDerivation (finalAttrs: rec {
     license = licenses.mit;
     maintainers = with maintainers; [ kuznero mdarocha ];
     mainProgram = "dotnet";
-    platforms = builtins.attrNames srcs;
+    platforms = attrNames srcs;
   };
 })
