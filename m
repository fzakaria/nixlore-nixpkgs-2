From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_ocamlPackages.inotify:_fix_tests_with_Lwt_=E2=89=A5?= =?utf-8?q?_5?=
Date: Sun, 28 Jun 2020 10:28:38 +0000
Message-ID: <91715.patch.2ec8ed1bf0eb@nixpkgs.nixlore.dev>
In-Reply-To: <91715@nixpkgs.nixlore.dev>
References: <91715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91715/commits/2ec8ed1bf0ebf4a665f8f8bb8c9898cb864862c0
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/inotify/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ocaml-modules/inotify/default.nix b/pkgs/development/ocaml-modules/inotify/default.nix
index e3599a2304ad..44b34beb79d6 100644
--- a/pkgs/development/ocaml-modules/inotify/default.nix
+++ b/pkgs/development/ocaml-modules/inotify/default.nix
@@ -25,6 +25,10 @@ stdenv.mkDerivation rec {
 	configureFlags = [ "--enable-lwt"
 	  (stdenv.lib.optionalString doCheck "--enable-tests") ];
 
+	postConfigure = stdenv.lib.optionalString doCheck ''
+	  echo '<lib_test/test_inotify_lwt.*>: pkg_threads' | tee -a _tags
+	'';
+
 	doCheck = true;
 	checkTarget = "test";
 
