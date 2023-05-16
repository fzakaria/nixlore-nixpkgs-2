From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kube-bench: add warning of kube-bench's impending retirement
Date: Tue, 16 May 2023 09:55:03 +0000
Message-ID: <232200.patch.aa6c12ecdc27@nixpkgs.nixlore.dev>
In-Reply-To: <232200@nixpkgs.nixlore.dev>
References: <232200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232200/commits/aa6c12ecdc273c5d271f0bf0e8c9e40acc4ea1e0
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/kube-bench/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/security/kube-bench/default.nix b/pkgs/tools/security/kube-bench/default.nix
index 83804b7fc302..e5c698aade75 100644
--- a/pkgs/tools/security/kube-bench/default.nix
+++ b/pkgs/tools/security/kube-bench/default.nix
@@ -1,5 +1,8 @@
 { lib, buildGoModule, fetchFromGitHub, installShellFiles }:
 
+builtins.trace
+("warning: kube-bench is being retired in favour of trivy - "
++ "https://github.com/aquasecurity/kube-bench/discussions/1432")
 buildGoModule rec {
   pname = "kube-bench";
   version = "0.6.13";
