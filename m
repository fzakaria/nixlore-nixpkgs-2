From: "fluepke" <fabian@luepke.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Add foldersFromFilesStructure to grafana
Date: Tue, 02 Feb 2021 20:48:39 +0000
Message-ID: <111682.patch.8cc37a8d8b2f@nixpkgs.nixlore.dev>
In-Reply-To: <111682@nixpkgs.nixlore.dev>
References: <111682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111682/commits/8cc37a8d8b2f9f65e4b4ab0c25c7ef71823d3f00
X-GitHub-Login: Fluepke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/grafana.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index c8515c4b8988..232aea143a79 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -200,6 +200,10 @@ let
           type = types.path;
           description = "Path grafana will watch for dashboards";
         };
+        foldersFromFilesStructure = mkOption {
+          type = types.bool;
+          description = "Maintain folder structure";
+        };
       };
     };
   };
