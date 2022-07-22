From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/omnisharp-roslyn/default.nix
Date: Fri, 22 Jul 2022 01:25:47 +0000
Message-ID: <182409.patch.ed3f454b74b0@nixpkgs.nixlore.dev>
In-Reply-To: <182409@nixpkgs.nixlore.dev>
References: <182409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182409/commits/ed3f454b74b065fac31d4300005729e0c7a93d8e
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/omnisharp-roslyn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/omnisharp-roslyn/default.nix b/pkgs/development/tools/omnisharp-roslyn/default.nix
index 592bb9e9caa0..871ba6d2ab92 100644
--- a/pkgs/development/tools/omnisharp-roslyn/default.nix
+++ b/pkgs/development/tools/omnisharp-roslyn/default.nix
@@ -51,13 +51,13 @@ buildDotnetModule rec {
   '';
 
   dontDotnetFixup = true; # we'll fix it ourselves
-  postFixup = (lib.optionalString stdenv.isLinux ''
+  postFixup = lib.optionalString stdenv.isLinux ''
     # Emulate what .NET 7 does to its binaries while a fix doesn't land in buildDotnetModule
     patchelf --set-interpreter $(patchelf --print-interpreter ${sdk_6_0}/dotnet) \
       --set-rpath $(patchelf --print-rpath ${sdk_6_0}/dotnet) \
       $out/lib/omnisharp-roslyn/OmniSharp
 
-  '') + ''
+  '' + ''
     # Now create a wrapper without DOTNET_ROOT
     # we explicitly don't set DOTNET_ROOT as it should get the one from PATH
     # as you can use any .NET SDK higher than 6 to run OmniSharp and you most
