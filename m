From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datadog-agent: 7.36.0 -> 7.38.2
Date: Sat, 09 Jul 2022 03:45:09 +0000
Message-ID: <180805.patch.c8945102e169@nixpkgs.nixlore.dev>
In-Reply-To: <180805@nixpkgs.nixlore.dev>
References: <180805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180805/commits/c8945102e16913bf0b653f9dbc2fb451fe2b7188
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proxy vendor to fix darwin
---
 pkgs/tools/networking/dd-agent/datadog-agent.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/dd-agent/datadog-agent.nix b/pkgs/tools/networking/dd-agent/datadog-agent.nix
index 0ea3407a4ada..846eb09cfa85 100644
--- a/pkgs/tools/networking/dd-agent/datadog-agent.nix
+++ b/pkgs/tools/networking/dd-agent/datadog-agent.nix
@@ -21,15 +21,16 @@ let
 
 in buildGoModule rec {
   pname = "datadog-agent";
-  version = "7.36.0";
+  version = "7.38.2";
 
   src = fetchFromGitHub {
     inherit owner repo;
     rev = version;
-    sha256 = "sha256-pkbgYE58T9QzV7nCzvfBoTt6Ue8cCMUBSuCBeDtdkzo=";
+    sha256 = "sha256-70g3txEn4ckHo0IZtZ9H0VnLliAEof25cLm6qlAt/a4=";
   };
 
-  vendorSha256 = "sha256-SxdSoZtRAdl3evCpb+3BHWf/uPYJJKgw0CL9scwNfGA=";
+  proxyVendor = true;
+  vendorSha256 = "sha256-3QGJx/ne9gM4Tjyv3am1i0BGE7ro+6aUweePNB1jwXo=";
 
   subPackages = [
     "cmd/agent"
