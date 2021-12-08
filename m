From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/25] autoPatchelfHook: add bintools dependency
Date: Wed, 08 Dec 2021 22:09:44 +0000
Message-ID: <149731.patch.9418ae992b8a@nixpkgs.nixlore.dev>
In-Reply-To: <149731@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731/commits/9418ae992b8ac44cf0e54d2cf5f2d2ed35a0cdef
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the very rare cases where it is not included by default.
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a5025712e43..e7727bf2891f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -149,6 +149,7 @@ with pkgs;
 
   autoPatchelfHook = makeSetupHook
     { name = "auto-patchelf-py-hook";
+      deps = [ bintools ];
       substitutions = {
         pythonInterpreter = "${python3.withPackages (ps: [ ps.pyelftools ])}/bin/python";
         py_script = ../build-support/setup-hooks/auto-patchelf.py;
