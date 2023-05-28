From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rbspy: add an update script
Date: Sun, 28 May 2023 05:03:38 +0000
Message-ID: <234560.patch.22781dbf83b2@nixpkgs.nixlore.dev>
In-Reply-To: <234560@nixpkgs.nixlore.dev>
References: <234560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234560/commits/22781dbf83b235f0bfc293fe37bbb611fb2fe809
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rbspy/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/rbspy/default.nix b/pkgs/development/tools/rbspy/default.nix
index 2a7ced543ba6..f31ec6d8c1d4 100644
--- a/pkgs/development/tools/rbspy/default.nix
+++ b/pkgs/development/tools/rbspy/default.nix
@@ -4,6 +4,7 @@
 , fetchFromGitHub
 , ruby
 , which
+, nix-update-script
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -46,6 +47,8 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [ ruby which ]
     ++ lib.optional stdenv.isDarwin rustPlatform.bindgenHook;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     homepage = "https://rbspy.github.io/";
     description = ''
