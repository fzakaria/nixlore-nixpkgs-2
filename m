From: "Quentin Revel" <qrevel@nottle.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awscli2: fix completion
Date: Fri, 13 Nov 2020 15:49:21 +0000
Message-ID: <103718.patch.54871c4ab89a@nixpkgs.nixlore.dev>
In-Reply-To: <103718@nixpkgs.nixlore.dev>
References: <103718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103718/commits/54871c4ab89a092203ee01b36fe2768249a7857c
X-GitHub-Login: qrevel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generate index file for shell completion

Fix #103709

See-also: https://github.com/Homebrew/homebrew-core/pull/57547/files
---
 pkgs/tools/admin/awscli2/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
index b6844767e608..13d4f7464de4 100644
--- a/pkgs/tools/admin/awscli2/default.nix
+++ b/pkgs/tools/admin/awscli2/default.nix
@@ -67,6 +67,9 @@ with py.pkgs; buildPythonApplication rec {
   ];
 
   postInstall = ''
+    mkdir -p $out/${python3.sitePackages}/awscli/data
+    ${python3.interpreter} scripts/gen-ac-index --index-location $out/${python3.sitePackages}/awscli/data/ac.index
+
     mkdir -p $out/share/bash-completion/completions
     echo "complete -C $out/bin/aws_completer aws" > $out/share/bash-completion/completions/awscli
 
