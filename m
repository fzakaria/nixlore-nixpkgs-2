From: "Walter Franzini" <5097668+wfranzini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-bug mentions the availability of git-bug-migration in nixpkgs
Date: Fri, 30 Dec 2022 15:32:12 +0000
Message-ID: <208372.patch.e61687236b9c@nixpkgs.nixlore.dev>
In-Reply-To: <208372@nixpkgs.nixlore.dev>
References: <208372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208372/commits/e61687236b9c3130769f6cf97974df1826940069
X-GitHub-Login: wfranzini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/git-bug/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/version-management/git-bug/default.nix b/pkgs/applications/version-management/git-bug/default.nix
index b85681a73cd9..d5462150d200 100644
--- a/pkgs/applications/version-management/git-bug/default.nix
+++ b/pkgs/applications/version-management/git-bug/default.nix
@@ -16,6 +16,14 @@ buildGoModule rec {
 
   doCheck = false;
 
+  postUnpack = ''
+     pwd
+     grep -rl "please use https://github.com/MichaelMure/git-bug-migration to upgrade" \
+     | xargs \
+       sed -r -i \
+           -e 's@(please use https://github.com/MichaelMure/git-bug-migration to upgrade[^"]*)"@\1 (hint: install nixpkgs#git-bug-migration)"@'
+  '';
+
   ldflags = [
     "-X github.com/MichaelMure/git-bug/commands.GitCommit=${rev}"
     "-X github.com/MichaelMure/git-bug/commands.GitLastTag=${version}"
