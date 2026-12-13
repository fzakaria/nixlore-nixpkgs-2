From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/80] step-cli: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:57 +0000
Message-ID: <601985.patch.8af35829726a@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/8af35829726a643985603438dc8041d49696dcc7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/step-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/st/step-cli/package.nix b/pkgs/by-name/st/step-cli/package.nix
index dac4a0e10a5a..660290a0ec5e 100644
--- a/pkgs/by-name/st/step-cli/package.nix
+++ b/pkgs/by-name/st/step-cli/package.nix
@@ -32,6 +32,8 @@ buildGoModule {
     "-X=main.Version=${version}"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   preCheck = ''
     # Tries to connect to smallstep.com
     rm command/certificate/remote_test.go
