From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] privacyidea: fix build
Date: Mon, 15 May 2023 11:11:38 +0000
Message-ID: <232024.patch.847b66d05514@nixpkgs.nixlore.dev>
In-Reply-To: <232024@nixpkgs.nixlore.dev>
References: <232024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232024/commits/847b66d0551456737741733fbd2bdec64c1b4326
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF #230712
Failing Hydra build: https://hydra.nixos.org/build/219779719

Another package leaked in a sphinx that's incompatible with the
dependency fixes in here. Removing that solves the issue.
---
 pkgs/applications/misc/privacyidea/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/misc/privacyidea/default.nix b/pkgs/applications/misc/privacyidea/default.nix
index 858eb6d2c21e..08497915ad92 100644
--- a/pkgs/applications/misc/privacyidea/default.nix
+++ b/pkgs/applications/misc/privacyidea/default.nix
@@ -167,6 +167,9 @@ let
         sphinxHook = null;
         sphinx-rtd-theme = null;
       }).overridePythonAttrs dropDocOutput;
+      deprecated = (super.deprecated.override {
+        sphinxHook = null;
+      }).overridePythonAttrs dropDocOutput;
     };
   };
 in
