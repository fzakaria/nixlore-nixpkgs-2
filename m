From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/80] kool: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:28 +0000
Message-ID: <601985.patch.f96029ecb396@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/f96029ecb396806223390b700c038f9e4172c628
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kool/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ko/kool/package.nix b/pkgs/by-name/ko/kool/package.nix
index 12499f5b7964..f15f5570bc45 100644
--- a/pkgs/by-name/ko/kool/package.nix
+++ b/pkgs/by-name/ko/kool/package.nix
@@ -36,6 +36,8 @@ buildGoModule (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "From local development to the cloud: development workflow made easy";
     mainProgram = "kool";
