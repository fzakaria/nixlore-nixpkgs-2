From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch-bin: add every extraRunpaths element to the runpath
Date: Sun, 13 Dec 2026 05:24:20 +0000
Message-ID: <601696.patch.d8cdc532a644@nixpkgs.nixlore.dev>
In-Reply-To: <601696@nixpkgs.nixlore.dev>
References: <601696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601696/commits/d8cdc532a64403b4f17c13ec11baab41463f6b4a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/bin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torch/bin/default.nix b/pkgs/development/python-modules/torch/bin/default.nix
index cdadb507ffda..15731e9c8335 100644
--- a/pkgs/development/python-modules/torch/bin/default.nix
+++ b/pkgs/development/python-modules/torch/bin/default.nix
@@ -153,7 +153,7 @@ buildPythonPackage {
   postPhases = lib.optionals stdenv.hostPlatform.isLinux [ "postPatchelfPhase" ];
   postPatchelfPhase = ''
     while IFS= read -r -d $'\0' elf ; do
-      for extra in $extraRunpaths ; do
+      for extra in "''${extraRunpaths[@]}"; do
         echo patchelf "$elf" --add-rpath "$extra" >&2
         patchelf "$elf" --add-rpath "$extra"
       done
