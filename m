From: "Mauricio Scheffer" <mauricioscheffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] aws-workspaces: fix patchelf for liblttng-ust
Date: Mon, 20 Sep 2021 18:20:26 +0000
Message-ID: <138734.patch.73c7b9c8c70b@nixpkgs.nixlore.dev>
In-Reply-To: <138734@nixpkgs.nixlore.dev>
References: <138734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138734/commits/73c7b9c8c70b6b41b2a48ee718dc30a43bde2311
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copied from github-runner @ fb7ac89d69cbf9eb0457e5fe688250616e7e2e3d
Fixes #138727
---
 .../applications/networking/remote/aws-workspaces/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/remote/aws-workspaces/default.nix b/pkgs/applications/networking/remote/aws-workspaces/default.nix
index 9efaa18e31f9..4e00cb9bdb42 100644
--- a/pkgs/applications/networking/remote/aws-workspaces/default.nix
+++ b/pkgs/applications/networking/remote/aws-workspaces/default.nix
@@ -45,6 +45,10 @@ stdenv.mkDerivation rec {
     ${dpkg}/bin/dpkg -x $src $out
   '';
 
+  preFixup = ''
+    patchelf --replace-needed liblttng-ust.so.0 liblttng-ust.so $out/bin/libcoreclrtraceptprovider.so
+  '';
+
   installPhase = ''
     mkdir -p $out/bin
     mv $out/opt/workspacesclient/* $out/bin
