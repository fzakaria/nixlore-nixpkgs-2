From: "PoweredByPie" <poweredbypie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] zls: Don't run configure step on Zig package
Date: Sat, 18 Feb 2023 07:53:08 +0000
Message-ID: <216923.patch.60acc5a74712@nixpkgs.nixlore.dev>
In-Reply-To: <216923@nixpkgs.nixlore.dev>
References: <216923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216923/commits/60acc5a74712284380a72a500e4de4c2cae0bba1
X-GitHub-Login: poweredbypie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follows convention of more popular Zig packages, such as `river`.
---
 pkgs/development/tools/language-servers/zls/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/language-servers/zls/default.nix b/pkgs/development/tools/language-servers/zls/default.nix
index fa3cecc18609..c68f80ceb24e 100644
--- a/pkgs/development/tools/language-servers/zls/default.nix
+++ b/pkgs/development/tools/language-servers/zls/default.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ zig ];
 
+  dontConfigure = true;
+
   preBuild = ''
     export HOME=$TMPDIR
   '';
