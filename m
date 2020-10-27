From: "Jonathan del Strother" <jdelStrother@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awscli2: generate autocompletion database
Date: Tue, 27 Oct 2020 16:22:01 +0000
Message-ID: <101861.patch.e2efc8974d98@nixpkgs.nixlore.dev>
In-Reply-To: <101861@nixpkgs.nixlore.dev>
References: <101861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101861/commits/e2efc8974d988335c6b5d4bd1fc0d6606953da88
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/awscli2/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
index e89df04e3bd1..ecccfb451fcb 100644
--- a/pkgs/tools/admin/awscli2/default.nix
+++ b/pkgs/tools/admin/awscli2/default.nix
@@ -72,6 +72,9 @@ with py.pkgs; buildPythonApplication rec {
     mkdir -p $out/share/zsh/site-functions
     mv $out/bin/aws_zsh_completer.sh $out/share/zsh/site-functions
     rm $out/bin/aws.cmd
+    # Generate completions
+    patchShebangs scripts/gen-ac-index
+    ./scripts/gen-ac-index --index-location $out/${python3.sitePackages}/awscli/data/ac.index
   '';
 
   passthru.python = py; # for aws_shell
