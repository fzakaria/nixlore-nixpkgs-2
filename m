From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitstatus: also install sh files
Date: Sat, 03 Oct 2020 06:20:08 +0000
Message-ID: <99440.patch.61d1967ab08e@nixpkgs.nixlore.dev>
In-Reply-To: <99440@nixpkgs.nixlore.dev>
References: <99440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99440/commits/61d1967ab08ed938261aeef79e280bc8cd3de56d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/gitstatus/default.nix     | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/version-management/git-and-tools/gitstatus/default.nix b/pkgs/applications/version-management/git-and-tools/gitstatus/default.nix
index cb41ae670573..5b7dbc521f6a 100644
--- a/pkgs/applications/version-management/git-and-tools/gitstatus/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/gitstatus/default.nix
@@ -13,11 +13,13 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ (callPackage ./romkatv_libgit2.nix {}) ];
   patchPhase = ''
+    sed -i '1i GITSTATUS_AUTO_INSTALL=''${GITSTATUS_AUTO_INSTALL-0}' gitstatus.plugin.sh
     sed -i '1i GITSTATUS_AUTO_INSTALL=''${GITSTATUS_AUTO_INSTALL-0}' gitstatus.plugin.zsh
     sed -i "1a GITSTATUS_DAEMON=$out/bin/gitstatusd" install
   '';
   installPhase = ''
     install -Dm755 usrbin/gitstatusd $out/bin/gitstatusd
+    install -Dm444 gitstatus.plugin.sh $out
     install -Dm444 gitstatus.plugin.zsh $out
     install -Dm555 install $out
     install -Dm444 build.info $out
@@ -26,6 +28,7 @@ stdenv.mkDerivation rec {
   # should not need to worry about.
   pathsToLink = [
     "/bin/gitstatusd"
+    "/gitstatus.plugin.sh"
     "/gitstatus.plugin.zsh"
   ];
 
