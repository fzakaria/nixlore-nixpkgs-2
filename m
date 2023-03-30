From: "wzy" <32936898+Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] visidata: fix #202165, add shell completions
Date: Thu, 30 Mar 2023 07:55:55 +0000
Message-ID: <223878.patch.e84cabb9732b@nixpkgs.nixlore.dev>
In-Reply-To: <223878@nixpkgs.nixlore.dev>
References: <223878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223878/commits/e84cabb9732b0faf6f216dc25c26daa223972521
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/visidata/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/misc/visidata/default.nix b/pkgs/applications/misc/visidata/default.nix
index 65fe488ee85f..f79afff6bb90 100644
--- a/pkgs/applications/misc/visidata/default.nix
+++ b/pkgs/applications/misc/visidata/default.nix
@@ -138,6 +138,11 @@ buildPythonApplication rec {
     version = "v${version}";
   };
 
+  postInstall = ''
+    dev/zsh-completion.py
+    install -Dm644 _${pname} -t $out/share/zsh/site-functions
+  '';
+
   meta = {
     description = "Interactive terminal multitool for tabular data";
     license = lib.licenses.gpl3;
