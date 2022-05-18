From: "Joscha" <joscha@plugh.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vscode-extensions.matklad.rust-analyzer: Add reminder to update script
Date: Wed, 18 May 2022 22:10:49 +0000
Message-ID: <173540.patch.26034c0fdfb6@nixpkgs.nixlore.dev>
In-Reply-To: <173540@nixpkgs.nixlore.dev>
References: <173540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173540/commits/26034c0fdfb649366cf8744c1fc51ec270ec0b05
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release tag was out-of-date even though the extension was updated
regularly. Ideally, the update script might increment it on its own,
like the rust-analyzer update script already does.
---
 .../editors/vscode/extensions/rust-analyzer/update.sh           | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/rust-analyzer/update.sh b/pkgs/applications/editors/vscode/extensions/rust-analyzer/update.sh
index 69e6e5cd0f85..3fa4e6f4c11f 100755
--- a/pkgs/applications/editors/vscode/extensions/rust-analyzer/update.sh
+++ b/pkgs/applications/editors/vscode/extensions/rust-analyzer/update.sh
@@ -47,3 +47,5 @@ else
 
     ./"$node_packages"/generate.sh
 fi
+
+echo "Remember to also update the revisionTag and hash in default.nix!"
