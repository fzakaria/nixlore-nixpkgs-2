From: "wzy" <32936898+Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] visidata: fix #202165, add shell completions
Date: Thu, 30 Mar 2023 09:38:39 +0000
Message-ID: <223894.patch.feacecfa26d6@nixpkgs.nixlore.dev>
In-Reply-To: <223894@nixpkgs.nixlore.dev>
References: <223894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223894/commits/feacecfa26d6a2f3b8928783603a54a2040e3453
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/visidata/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/misc/visidata/default.nix b/pkgs/applications/misc/visidata/default.nix
index 65fe488ee85f..48b2a95ae672 100644
--- a/pkgs/applications/misc/visidata/default.nix
+++ b/pkgs/applications/misc/visidata/default.nix
@@ -130,6 +130,10 @@ buildPythonApplication rec {
     bash dev/test.sh
     runHook postCheck
   '';
+  postInstall = ''
+    python dev/zsh-completion.py
+    install -Dm644 _${pname} -t $out/share/zsh/site-functions
+  '';
 
   pythonImportsCheck = ["visidata"];
 
