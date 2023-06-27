From: "rewine" <lhongxu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpeditor: fixup build
Date: Tue, 27 Jun 2023 02:55:58 +0000
Message-ID: <240037.patch.2229c311e4a7@nixpkgs.nixlore.dev>
In-Reply-To: <240037@nixpkgs.nixlore.dev>
References: <240037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240037/commits/2229c311e4a70762a33887c0442e0d16ccecf4c5
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cpeditor require c++14, the setting of CMAKE_CXX_STANDARD does not seem to affect submodules
---
 pkgs/applications/editors/cpeditor/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/cpeditor/default.nix b/pkgs/applications/editors/cpeditor/default.nix
index eaa2b0d9959c..718c3fdd20fd 100644
--- a/pkgs/applications/editors/cpeditor/default.nix
+++ b/pkgs/applications/editors/cpeditor/default.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation rec {
     substituteInPlace src/Core/Runner.cpp --replace "/bin/bash" "${runtimeShell}"
   '';
 
+  env.NIX_CFLAGS_COMPILE = "-std=c++14";
+
   meta = with lib; {
     description = "An IDE specially designed for competitive programming";
     homepage = "https://cpeditor.org";
