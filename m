From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] obfs4: install manpage
Date: Thu, 01 Dec 2022 13:49:02 +0000
Message-ID: <203929.patch.92e372174cc0@nixpkgs.nixlore.dev>
In-Reply-To: <203929@nixpkgs.nixlore.dev>
References: <203929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203929/commits/92e372174cc0109b9987f7a1888245ac6b196102
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/obfs4/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/obfs4/default.nix b/pkgs/tools/networking/obfs4/default.nix
index 8eb3e8f55d05..edaf6d27c8d8 100644
--- a/pkgs/tools/networking/obfs4/default.nix
+++ b/pkgs/tools/networking/obfs4/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitLab }:
+{ lib, buildGoModule, fetchFromGitLab, installShellFiles }:
 
 buildGoModule rec {
   pname = "obfs4";
@@ -17,6 +17,12 @@ buildGoModule rec {
 
   ldflags = [ "-s" "-w" ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installManPage doc/obfs4proxy.1
+  '';
+
   meta = with lib; {
     description = "Circumvents censorship by transforming Tor traffic between clients and bridges";
     longDescription = ''
