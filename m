From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentabletdriver: add buildInputs
Date: Thu, 04 Aug 2022 12:39:33 +0000
Message-ID: <185135.patch.193925b8b920@nixpkgs.nixlore.dev>
In-Reply-To: <185135@nixpkgs.nixlore.dev>
References: <185135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185135/commits/193925b8b92014a402f1b2edd2ee9bded3562179
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should fix issue: #184652

(cherry picked from commit f15b4a5b05af136a3efe67eb93528bd077951952)
---
 pkgs/tools/X11/opentabletdriver/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/X11/opentabletdriver/default.nix b/pkgs/tools/X11/opentabletdriver/default.nix
index 3b631c22d15d..78f1d0eb556f 100644
--- a/pkgs/tools/X11/opentabletdriver/default.nix
+++ b/pkgs/tools/X11/opentabletdriver/default.nix
@@ -59,6 +59,8 @@ buildDotnetModule rec {
     udev
   ];
 
+  buildInputs = runtimeDeps;
+
   doCheck = true;
   testProjectFile = "OpenTabletDriver.Tests/OpenTabletDriver.Tests.csproj";
 
