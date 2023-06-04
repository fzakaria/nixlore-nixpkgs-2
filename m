From: "LoveIsGrief" <loveisgrief@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] addOpenGLRunpath: add description
Date: Sun, 04 Jun 2023 15:17:47 +0000
Message-ID: <235941.patch.23937d720af1@nixpkgs.nixlore.dev>
In-Reply-To: <235941@nixpkgs.nixlore.dev>
References: <235941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235941/commits/23937d720af1ba81d3144180933a5896725ecfa1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/add-opengl-runpath/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/add-opengl-runpath/default.nix b/pkgs/build-support/add-opengl-runpath/default.nix
index 5cab0937e074..569d92fc5fe1 100644
--- a/pkgs/build-support/add-opengl-runpath/default.nix
+++ b/pkgs/build-support/add-opengl-runpath/default.nix
@@ -9,4 +9,8 @@ stdenv.mkDerivation {
     mkdir -p $out/nix-support
     substituteAll ${./setup-hook.sh} $out/nix-support/setup-hook
   '';
+
+  meta = {
+    description = "Build support script to set RUNPATH so that driver libraries in /run/opengl-driver(-32)/lib can be found";
+  }
 }
