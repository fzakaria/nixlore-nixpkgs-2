From: =?utf-8?q?Stephan_He=C3=9Felmann?= <shesselm@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jira-cli-go: fix darwin build
Date: Sat, 11 Feb 2023 00:41:13 +0000
Message-ID: <215753.patch.2f5623dda2c0@nixpkgs.nixlore.dev>
In-Reply-To: <215753@nixpkgs.nixlore.dev>
References: <215753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215753/commits/2f5623dda2c0ada35a86ba0e075f77dcdb3cd6d4
X-GitHub-Login: stehessel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/jira-cli-go/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/jira-cli-go/default.nix b/pkgs/development/tools/jira-cli-go/default.nix
index 31d6d281ba5f..a64fab3353fe 100644
--- a/pkgs/development/tools/jira-cli-go/default.nix
+++ b/pkgs/development/tools/jira-cli-go/default.nix
@@ -20,6 +20,8 @@ buildGoModule rec {
     "-X github.com/ankitpokhrel/jira-cli/internal/version.Version=${version}"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [ less more ]; # Tests expect a pager in $PATH
 
   passthru = {
