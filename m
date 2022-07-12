From: "Tae Selene Sandoval Murgan" <tssm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim-remote: disable tests on Darwin
Date: Tue, 12 Jul 2022 07:01:55 +0000
Message-ID: <181190.patch.feebd9cac450@nixpkgs.nixlore.dev>
In-Reply-To: <181190@nixpkgs.nixlore.dev>
References: <181190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181190/commits/feebd9cac45064f3dc7ab664fe616b5b6724decf
X-GitHub-Login: tssm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only enabled test started to fail with write errors. Setting
HOME=$TMPDIR works, but then it fails the same way than the disabled
ones
---
 pkgs/applications/editors/neovim/neovim-remote.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/neovim/neovim-remote.nix b/pkgs/applications/editors/neovim/neovim-remote.nix
index ef3b1590c109..b18811dd0980 100644
--- a/pkgs/applications/editors/neovim/neovim-remote.nix
+++ b/pkgs/applications/editors/neovim/neovim-remote.nix
@@ -33,6 +33,8 @@ with python3.pkgs; buildPythonApplication rec {
     "test_escape_double_quotes_in_filenames"
   ];
 
+  doCheck = !stdenv.isDarwin;
+
   meta = with lib; {
     description = "A tool that helps controlling nvim processes from a terminal";
     homepage = "https://github.com/mhinz/neovim-remote/";
