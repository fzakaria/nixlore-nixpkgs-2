From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] paperless-ngx: restrict platforms to linux
Date: Thu, 22 Jun 2023 18:24:52 +0000
Message-ID: <239239.patch.8ae2739959c5@nixpkgs.nixlore.dev>
In-Reply-To: <239239@nixpkgs.nixlore.dev>
References: <239239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239239/commits/8ae2739959c5cb3cb42806e949a0992c189523e6
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin is not supported upstream, and the build fails there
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
