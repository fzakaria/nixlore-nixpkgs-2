From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/80] filebrowser-quantum: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:09 +0000
Message-ID: <601985.patch.8b135b2a1eac@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/8b135b2a1eac828c41f053328eb2ac1f95298844
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filebrowser-quantum/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fi/filebrowser-quantum/package.nix b/pkgs/by-name/fi/filebrowser-quantum/package.nix
index 738ce19e31a0..003ee997386d 100644
--- a/pkgs/by-name/fi/filebrowser-quantum/package.nix
+++ b/pkgs/by-name/fi/filebrowser-quantum/package.nix
@@ -78,6 +78,8 @@ buildGo127Module {
     "-X github.com/gtsteffaniak/filebrowser/backend/internal/version.Version=testing"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   passthru = {
     inherit frontend;
     updateScript = nix-update-script {
