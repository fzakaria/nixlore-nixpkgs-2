From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.developer_cmds: add -fcommon workaround
Date: Sun, 05 Jun 2022 12:43:42 +0000
Message-ID: <176389.patch.2923e72443fe@nixpkgs.nixlore.dev>
In-Reply-To: <176389@nixpkgs.nixlore.dev>
References: <176389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176389/commits/2923e72443fe791333ee6ec4e3244b60dfca1db5
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround build failure on -fno-common toolchains like upstream
clang-11. Otherwise build fails as:

    duplicate symbol '_btype_2' in:args.o pr_comment.o
---
 .../darwin/apple-source-releases/developer_cmds/default.nix   | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/developer_cmds/default.nix b/pkgs/os-specific/darwin/apple-source-releases/developer_cmds/default.nix
index f2c4ec32146f..18233cfc5227 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/developer_cmds/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/developer_cmds/default.nix
@@ -16,6 +16,10 @@ appleDerivation {
       --replace "/usr/bin/cpp" "$out/bin/clang-cpp"
   '';
 
+  # Workaround build failure on -fno-common toolchains:
+  #   duplicate symbol '_btype_2' in:args.o pr_comment.o
+  NIX_CFLAGS_COMPILE = "-fcommon";
+
   # temporary install phase until xcodebuild has "install" support
   installPhase = ''
     for f in Products/Release/*; do
