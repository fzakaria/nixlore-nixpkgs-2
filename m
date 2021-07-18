From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-sync: Wrap both binaries
Date: Sun, 18 Jul 2021 04:49:08 +0000
Message-ID: <130515.patch.633993eee29d@nixpkgs.nixlore.dev>
In-Reply-To: <130515@nixpkgs.nixlore.dev>
References: <130515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130515/commits/633993eee29d4a0092ea12b58741c108718a7308
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/git-sync/default.nix  | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git-sync/default.nix b/pkgs/applications/version-management/git-and-tools/git-sync/default.nix
index 15d0fe9bc0fd..f23a73bf049e 100644
--- a/pkgs/applications/version-management/git-and-tools/git-sync/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-sync/default.nix
@@ -31,8 +31,13 @@ stdenv.mkDerivation rec {
   fixupPhase = ''
     patchShebangs $out/bin
 
+    wrap_path="${wrapperPath}":$out/bin
+
     wrapProgram $out/bin/git-sync \
-      --prefix PATH : "${wrapperPath}"
+      --prefix PATH : $wrap_path
+
+    wrapProgram $out/bin/git-sync-on-inotify \
+      --prefix PATH : $wrap_path
   '';
 
   meta = {
