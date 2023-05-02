From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shellhub-agent: add tests.version for checking if version matches
Date: Tue, 02 May 2023 17:41:38 +0000
Message-ID: <229507.patch.28b07a359bed@nixpkgs.nixlore.dev>
In-Reply-To: <229507@nixpkgs.nixlore.dev>
References: <229507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229507/commits/28b07a359bed825b96aa0e9aa6c97e5747682b47
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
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
