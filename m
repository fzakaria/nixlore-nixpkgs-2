From: "Moritz Schaefer" <mail@moritzs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sparkleshare: add missing 'bash' dependency
Date: Thu, 07 Jan 2021 13:29:38 +0000
Message-ID: <108668.patch.b78ec6015784@nixpkgs.nixlore.dev>
In-Reply-To: <108668@nixpkgs.nixlore.dev>
References: <108668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108668/commits/b78ec601578438f9b149904983ad07fe1df94234
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sparkleshare requires 'sh' to be in its PATH, or push-operations fail. Its PATH consists of a single entry, which is configured in the postInstall phase. The bash-derivative includes 'sh', and adding it to the dependencies resolves the issue.
---
 pkgs/applications/version-management/sparkleshare/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/version-management/sparkleshare/default.nix b/pkgs/applications/version-management/sparkleshare/default.nix
index 6f639ecd77fa..a7d1f86652c1 100644
--- a/pkgs/applications/version-management/sparkleshare/default.nix
+++ b/pkgs/applications/version-management/sparkleshare/default.nix
@@ -1,5 +1,6 @@
 {
   appindicator-sharp,
+  bash,
   coreutils,
   fetchFromGitHub,
   git,
@@ -57,6 +58,7 @@ stdenv.mkDerivation rec {
         --set PATH ${symlinkJoin {
           name = "mono-path";
           paths = [
+            bash
             coreutils
             git
             git-lfs
