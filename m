From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnetPackages.Nuget: fix runtime error
Date: Tue, 20 Jul 2021 18:33:17 +0000
Message-ID: <130837.patch.a015aaf1c9e0@nixpkgs.nixlore.dev>
In-Reply-To: <130837@nixpkgs.nixlore.dev>
References: <130837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130837/commits/a015aaf1c9e0bcccfa128cb5030952c9940acea2
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

configurePhase breaks the binary and results in
`File does not contain a valid CIL image.`
---
 pkgs/top-level/dotnet-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
index f13e1f919b5d..06d7693006bb 100644
--- a/pkgs/top-level/dotnet-packages.nix
+++ b/pkgs/top-level/dotnet-packages.nix
@@ -296,6 +296,9 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
       sha256 = "07r63xam6icm17pf6amh1qkmna13nxa3ncdan7a3ql307i5isriz";
     };
 
+    # configurePhase breaks the binary and results in
+    # `File does not contain a valid CIL image.`
+    dontConfigure = true;
     dontBuild = true;
 
     outputFiles = [ "*" ];
