From: "Brian Leung" <leungbk@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-ignore: install shell completions
Date: Tue, 17 May 2022 03:07:05 +0000
Message-ID: <173341.patch.c1436e20bfbd@nixpkgs.nixlore.dev>
In-Reply-To: <173341@nixpkgs.nixlore.dev>
References: <173341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173341/commits/c1436e20bfbd8d3dd62d8ee591cbd25c99d02db7
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/git-ignore/default.nix     | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/version-management/git-and-tools/git-ignore/default.nix b/pkgs/applications/version-management/git-and-tools/git-ignore/default.nix
index 0cbda8733d3f..98da70a274e4 100644
--- a/pkgs/applications/version-management/git-and-tools/git-ignore/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-ignore/default.nix
@@ -23,6 +23,8 @@ buildRustPackage rec {
 
   postInstall = ''
     installManPage assets/git-ignore.1
+    # There's also .elv and .ps1 completion files but I don't know where to install those
+    installShellCompletion assets/git-ignore.{bash,fish} --zsh assets/_git-ignore
   '';
 
   meta = with lib; {
