From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polkadot: handle version without `leaveDotGit`
Date: Fri, 11 Feb 2022 20:45:16 +0000
Message-ID: <159335.patch.08b804d122b1@nixpkgs.nixlore.dev>
In-Reply-To: <159335@nixpkgs.nixlore.dev>
References: <159335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159335/commits/08b804d122b1ff5b10525175ecd952f5aed048b6
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Leaving the `.git` directory around results in reproducibility
issues[0].

[0]: https://github.com/NixOS/nixpkgs/issues/8567
---
 .../blockchains/polkadot/default.nix          | 23 ++-----------------
 1 file changed, 2 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/blockchains/polkadot/default.nix b/pkgs/applications/blockchains/polkadot/default.nix
index 1210caaa2519..a5d6c929e54f 100644
--- a/pkgs/applications/blockchains/polkadot/default.nix
+++ b/pkgs/applications/blockchains/polkadot/default.nix
@@ -15,34 +15,15 @@ rustPlatform.buildRustPackage rec {
     repo = "polkadot";
     rev = "v${version}";
     sha256 = "sha256-NXuYUmo80rrBZCcuISKon48SKyyJrkzCEhggxaJNfBM=";
-
-    # see the comment below on fakeGit for how this is used
-    leaveDotGit = true;
-    postFetch = ''
-      ( cd $out; git rev-parse --short HEAD > .git_commit )
-      rm -rf $out/.git
-    '';
   };
 
   cargoSha256 = "sha256-PIORMTzQbMdlrKwuF4MiGrLlg2nQpgLRsaHHeiCbqrg=";
 
   nativeBuildInputs =
     let
-      # the build process of polkadot requires a .git folder in order to determine
-      # the git commit hash that is being built and add it to the version string.
-      # since having a .git folder introduces reproducibility issues to the nix
-      # build, we check the git commit hash after fetching the source and save it
-      # into a .git_commit file, and then delete the .git folder. then we create a
-      # fake git command that will just return the contents of this file, which will
-      # be used when the polkadot build calls `git rev-parse` to fetch the commit
-      # hash.
+      # this mocks git to return the truncated SHA hash we get from Nix
       fakeGit = writeShellScriptBin "git" ''
-        if [[ $@ = "rev-parse --short HEAD" ]]; then
-          cat /build/source/.git_commit
-        else
-          >&2 echo "Unknown command: $@"
-          exit 1
-        fi
+        echo ${builtins.substring 0 6 version}
       '';
     in
     [ clang fakeGit ];
