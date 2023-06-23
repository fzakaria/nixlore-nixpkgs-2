From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] paperless-ngx: restrict platforms to linux
Date: Fri, 23 Jun 2023 17:25:26 +0000
Message-ID: <239418.patch.729ecf95e0aa@nixpkgs.nixlore.dev>
In-Reply-To: <239418@nixpkgs.nixlore.dev>
References: <239418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239418/commits/729ecf95e0aa6c38788c80ff8a8290ed1eb1517d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin is not supported upstream, and the build fails there

(cherry picked from commit 8ae2739959c5cb3cb42806e949a0992c189523e6)
---
 pkgs/applications/office/paperless-ngx/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
index 4c3f861b2bda..1993a2895e36 100644
--- a/pkgs/applications/office/paperless-ngx/default.nix
+++ b/pkgs/applications/office/paperless-ngx/default.nix
@@ -288,6 +288,7 @@ python.pkgs.buildPythonApplication rec {
     homepage = "https://docs.paperless-ngx.com/";
     changelog = "https://github.com/paperless-ngx/paperless-ngx/releases/tag/v${version}";
     license = licenses.gpl3Only;
+    platforms = platforms.linux;
     maintainers = with maintainers; [ lukegb gador erikarvstedt ];
   };
 }
