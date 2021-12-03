From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim: prepend `extraMakeWrapperArgs` in wrapper with a space
Date: Fri, 03 Dec 2021 15:42:19 +0000
Message-ID: <148455.patch.e48a01a7223b@nixpkgs.nixlore.dev>
In-Reply-To: <148455@nixpkgs.nixlore.dev>
References: <148455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148455/commits/e48a01a7223b70e30b33b1d17bd987d934ef3808
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When having an expression like

    with import ./. {};
    neovim.override {
      extraMakeWrapperArgs = "--prefix PATH : /foo/bar";
    }

the derivation builds fine on 21.05, but breaks on 21.11 with

    Builder called die: makeWrapper doesn't understand the arg PATH
    Backtrace:
    105 makeWrapper /nix/store/6rnp1psxb8lhyrgfaif9hvs94anvs3hg-hook/nix-support/setup-hook
    12 source /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90
    1306 genericBuild /nix/store/bk68rnn1hc3nvy64snpiklidxkiw7wry-stdenv-linux/setup
    2 main /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh

This is because now the invocation of `makeWrapper` in the builder looks
like

    '--prefix' 'LUA_CPATH' ';' '/nix/store/jxz9x9xp1ss6w06022c2dljjnhqqmck1-luajit-2.1.0-2021-10-27-env/lib/lua/5.1/?.so'--prefix PATH : abc

So basically a space is missing in the concatenation which was most
likely forgotten during one of the most recent refactorings[1].

[1] c73371e04b97493a34ac24ca09abc6a726d07697

(cherry picked from commit e62cce4678ab748b130aca876b48946b9ef9a669)
---
 pkgs/applications/editors/neovim/utils.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
index bf0d80d1f07d..e721457f2df0 100644
--- a/pkgs/applications/editors/neovim/utils.nix
+++ b/pkgs/applications/editors/neovim/utils.nix
@@ -177,7 +177,7 @@ let
     assert withPython -> throw "Python2 support has been removed from neovim, please remove withPython and extraPythonPackages.";
 
     wrapNeovimUnstable neovim (res // {
-      wrapperArgs = lib.escapeShellArgs res.wrapperArgs + extraMakeWrapperArgs;
+      wrapperArgs = lib.escapeShellArgs res.wrapperArgs + " " + extraMakeWrapperArgs;
       wrapRc = (configure != {});
   });
 in
