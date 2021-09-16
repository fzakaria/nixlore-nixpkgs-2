From: "Pavel Shirshov" <pshirshov@eml.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: bundled ripgrep fixed
Date: Thu, 16 Sep 2021 15:33:21 +0000
Message-ID: <138158.patch.d25215779e4e@nixpkgs.nixlore.dev>
In-Reply-To: <138158@nixpkgs.nixlore.dev>
References: <138158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138158/commits/d25215779e4ef3541cd683ce480e205ed426dbd9
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 7e50c0ed2cd7..49836b94d81b 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -121,6 +121,9 @@ let
         --replace "/usr/bin/pkexec" "/run/wrappers/bin/pkexec" \
         --replace "/bin/bash" "${bash}/bin/bash"
       rm -rf "$packed"
+
+      # this fixes bundled ripgrep
+      chmod +x resources/app/node_modules/vscode-ripgrep/bin/rg
     '';
 
     inherit meta;
