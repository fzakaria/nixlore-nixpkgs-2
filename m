From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gen6dns: install manpage
Date: Tue, 06 Sep 2022 20:27:32 +0000
Message-ID: <190054.patch.9c7d190b7310@nixpkgs.nixlore.dev>
In-Reply-To: <190054@nixpkgs.nixlore.dev>
References: <190054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190054/commits/9c7d190b73101a3c7f94a102fbc768e7d2476ed3
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/gen6dns/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/gen6dns/default.nix b/pkgs/tools/networking/gen6dns/default.nix
index b69e2a299e6c..6f020c2a6636 100644
--- a/pkgs/tools/networking/gen6dns/default.nix
+++ b/pkgs/tools/networking/gen6dns/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl }:
+{ lib, stdenv, fetchurl, installShellFiles }:
 
 stdenv.mkDerivation rec {
   pname = "gen6dns";
@@ -9,10 +9,16 @@ stdenv.mkDerivation rec {
     hash = "sha256-MhYfgzbGPmrhPx89EpObrEkxaII7uz4TbWXeEGF7Xws=";
   };
 
+  nativeBuildInputs = [ installShellFiles ];
+
   preInstall = ''
     mkdir -p $out/bin
   '';
 
+  postInstall = ''
+    installManPage gen6dns.1
+  '';
+
   makeFlags = [ "INSTALL_DIR=$(out)/bin" ];
 
   meta = with lib; {
