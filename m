From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vscode: fix eval-breaking package outputs
Date: Wed, 05 Jul 2023 14:00:41 +0000
Message-ID: <241697.patch.bb9e80b6f34a@nixpkgs.nixlore.dev>
In-Reply-To: <241697@nixpkgs.nixlore.dev>
References: <241697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241697/commits/bb9e80b6f34a76592d044fc8282b82943d594570
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index e9d6a51c7b8b..532b04ea5545 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -12,10 +12,10 @@
 
 # Attributes inherit from specific versions
 , version, src, meta, sourceRoot, commandLineArgs
-, executableName, longName, shortName, pname, updateScript, sourceExecutableName
+, executableName, longName, shortName, pname, updateScript
 , dontFixup ? false
 , rev ? null, vscodeServer ? null
-
+, sourceExecutableName ? executableName
 , useVSCodeRipgrep ? false
 , ripgrep
 }:
