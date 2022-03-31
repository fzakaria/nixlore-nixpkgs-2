From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/22] kooha: disable doInstallCheck enable doCheck
Date: Thu, 31 Mar 2022 23:20:52 +0000
Message-ID: <166730.patch.ac939ea0690b@nixpkgs.nixlore.dev>
In-Reply-To: <166730@nixpkgs.nixlore.dev>
References: <166730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166730/commits/ac939ea0690b51443996154c2f45d7764866d41f
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kooha/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/kooha/default.nix b/pkgs/applications/video/kooha/default.nix
index 46480456d136..931516d56283 100644
--- a/pkgs/applications/video/kooha/default.nix
+++ b/pkgs/applications/video/kooha/default.nix
@@ -71,7 +71,11 @@ stdenv.mkDerivation rec {
     substituteInPlace meson.build --replace '>= 1.0.0-alpha.1' '>= 1.0.0'
   '';
 
-  doInstallCheck = true;
+  doCheck = true;
+
+  # thread 'main' panicked at 'Unable to start GTK4.: BoolError { message: "Failed to
+  # initialize GTK", filename: "/build/kooha-2.0.1-vendor.tar.gz/gtk4/src/rt.rs", function: "gtk4::rt", line: 120 }', src/main.rs:37:17
+  doInstallCheck = false;
 
   installCheckPhase = ''
     $out/bin/kooha --help
