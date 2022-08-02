From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentabletdriver: add buildInputs
Date: Tue, 02 Aug 2022 15:58:20 +0000
Message-ID: <184846.patch.f15b4a5b05af@nixpkgs.nixlore.dev>
In-Reply-To: <184846@nixpkgs.nixlore.dev>
References: <184846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184846/commits/f15b4a5b05af136a3efe67eb93528bd077951952
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should fix issue: #184652
---
 pkgs/tools/X11/opentabletdriver/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/X11/opentabletdriver/default.nix b/pkgs/tools/X11/opentabletdriver/default.nix
index 50d7af80a033..e43e4e1947d9 100644
--- a/pkgs/tools/X11/opentabletdriver/default.nix
+++ b/pkgs/tools/X11/opentabletdriver/default.nix
@@ -56,6 +56,8 @@ buildDotnetModule rec {
     udev
   ];
 
+  buildInputs = runtimeDeps;
+
   doCheck = true;
   testProjectFile = "OpenTabletDriver.Tests/OpenTabletDriver.Tests.csproj";
 
