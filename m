From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] checkov: Fix exe not executable
Date: Mon, 14 Nov 2022 15:23:34 +0000
Message-ID: <201195.patch.41c56cadffe2@nixpkgs.nixlore.dev>
In-Reply-To: <201195@nixpkgs.nixlore.dev>
References: <201195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201195/commits/41c56cadffe23835e60489f846675cb9e3c0a804
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really sure why it’s not—it’s executable in the Git repo and is
listed properly as a script in setup.py.
---
 pkgs/development/tools/analysis/checkov/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/analysis/checkov/default.nix b/pkgs/development/tools/analysis/checkov/default.nix
index b89a9695939c..105080ce2230 100644
--- a/pkgs/development/tools/analysis/checkov/default.nix
+++ b/pkgs/development/tools/analysis/checkov/default.nix
@@ -141,6 +141,10 @@ buildPythonApplication rec {
     "checkov"
   ];
 
+  postInstall = ''
+    chmod +x $out/bin/checkov
+  '';
+
   meta = with lib; {
     description = "Static code analysis tool for infrastructure-as-code";
     homepage = "https://github.com/bridgecrewio/checkov";
