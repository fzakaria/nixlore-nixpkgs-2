From: "Jason Miller" <mailings-github@millerjason.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] macvim: disable broken interpreters
Date: Sun, 25 Jun 2023 23:18:16 +0000
Message-ID: <239842.patch.1c3371239048@nixpkgs.nixlore.dev>
In-Reply-To: <239842@nixpkgs.nixlore.dev>
References: <239842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239842/commits/1c3371239048d81ba1c7684e186d913306a02120
X-GitHub-Login: millerjason
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/macvim.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
index 8440d1fd6d9c..577b903e37b9 100644
--- a/pkgs/applications/editors/vim/macvim.nix
+++ b/pkgs/applications/editors/vim/macvim.nix
@@ -55,8 +55,9 @@ stdenv.mkDerivation {
       "--enable-nls"
       "--enable-luainterp=dynamic"
       "--enable-python3interp=dynamic"
-      "--enable-perlinterp=dynamic"
-      "--enable-rubyinterp=dynamic"
+      # TODO: re-add theses once dynamic language support restored
+      # "--enable-perlinterp=dynamic"
+      # "--enable-rubyinterp=dynamic"
       "--enable-tclinterp=yes"
       "--without-local-dir"
       "--with-luajit"
