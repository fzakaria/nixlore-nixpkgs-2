From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] TMP python3Packages.typer: attempt aarch64 test fix
Date: Fri, 27 May 2022 19:18:26 +0000
Message-ID: <174995.patch.d479a1cc12fc@nixpkgs.nixlore.dev>
In-Reply-To: <174995@nixpkgs.nixlore.dev>
References: <174995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174995/commits/d479a1cc12fcec749e938158c56492f4f65d77e6
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/typer/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/typer/default.nix b/pkgs/development/python-modules/typer/default.nix
index 9ef2b53b9470..49fdaa6c8a94 100644
--- a/pkgs/development/python-modules/typer/default.nix
+++ b/pkgs/development/python-modules/typer/default.nix
@@ -25,6 +25,11 @@ buildPythonPackage rec {
     sha256 = "sha256-Vkau8Nk2ssdhoQOT8DhO5rXH/guz5c1xCxcTTKHZnP8=";
   };
 
+  postPatch = ''
+    substituteInPlace tests/test_completion/test_completion.py \
+      --replace '"/bin/bash"' '"'"$SHELL"'"'
+  '';
+
   nativeBuildInputs = [
     flit-core
   ];
