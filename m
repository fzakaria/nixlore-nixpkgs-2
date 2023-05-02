From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shellhub-agent: add tests.version for checking if version matches
Date: Tue, 02 May 2023 23:22:41 +0000
Message-ID: <229562.patch.537210d20e22@nixpkgs.nixlore.dev>
In-Reply-To: <229562@nixpkgs.nixlore.dev>
References: <229562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229562/commits/537210d20e2217ef61a99ddb1bac8fe49a7f81cf
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
(cherry picked from commit 28b07a359bed825b96aa0e9aa6c97e5747682b47)
---
 pkgs/applications/networking/shellhub-agent/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/networking/shellhub-agent/default.nix b/pkgs/applications/networking/shellhub-agent/default.nix
index 90dca7c9f716..3e3a5eee5f89 100644
--- a/pkgs/applications/networking/shellhub-agent/default.nix
+++ b/pkgs/applications/networking/shellhub-agent/default.nix
@@ -5,6 +5,8 @@
 , makeWrapper
 , openssh
 , libxcrypt
+, testers
+, shellhub-agent
 }:
 
 buildGo120Module rec {
@@ -29,6 +31,12 @@ buildGo120Module rec {
       rev-prefix = "v";
       ignoredVersions = ".(rc|beta).*";
     };
+
+    tests.version = testers.testVersion {
+      package = shellhub-agent;
+      command = "agent --version";
+      version = "v${version}";
+    };
   };
 
   nativeBuildInputs = [ makeWrapper ];
