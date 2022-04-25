From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hcloud: 1.29.0 -> 1.29.5
Date: Mon, 25 Apr 2022 22:09:44 +0000
Message-ID: <170335.patch.9759288f3407@nixpkgs.nixlore.dev>
In-Reply-To: <170335@nixpkgs.nixlore.dev>
References: <170335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170335/commits/9759288f340754dbe1a33e55343a1931eb807140
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Enable tests
* Minor refactoring
---
 pkgs/development/tools/hcloud/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/hcloud/default.nix b/pkgs/development/tools/hcloud/default.nix
index 0e9474e4f390..4d7197937d70 100644
--- a/pkgs/development/tools/hcloud/default.nix
+++ b/pkgs/development/tools/hcloud/default.nix
@@ -2,22 +2,23 @@
 
 buildGoModule rec {
   pname = "hcloud";
-  version = "1.29.0";
+  version = "1.29.5";
 
   src = fetchFromGitHub {
     owner = "hetznercloud";
     repo = "cli";
     rev = "v${version}";
-    sha256 = "sha256-B5L4vK5JkcYHqdyxAsP+tBcA6PtM2Gd4JwtW5nMuIXQ=";
+    sha256 = "sha256-a+AXWr/60VFdNk+UkDYRXo5ib8LvaCVpjNi1GFrRVho=";
   };
 
-  nativeBuildInputs = [ installShellFiles ];
-
-  vendorSha256 = "sha256-3YU6vAIzTzkEwyMPH4QSUuQ1PQlrWnfRRCA1fHMny48=";
+  vendorSha256 = "sha256-iJnjmfP9BcT+OXotbS2+OSWGxQaMXwdlR1WTi04FesM=";
 
-  doCheck = false;
+  ldflags = [
+    "-s" "-w"
+    "-X github.com/hetznercloud/cli/cli.Version=${version}"
+  ];
 
-  ldflags = [ "-s" "-w" "-X github.com/hetznercloud/cli/cli.Version=${version}" ];
+  nativeBuildInputs = [ installShellFiles ];
 
   postInstall = ''
     for shell in bash zsh; do
