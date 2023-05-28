From: "Anurag" <contact.anurag7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] falcoctl: init at 0.5.0
Date: Sun, 28 May 2023 16:58:28 +0000
Message-ID: <234648.patch.34f8702a4822@nixpkgs.nixlore.dev>
In-Reply-To: <234648@nixpkgs.nixlore.dev>
References: <234648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234648/commits/34f8702a482204b668e10f78fe3662692d4272fb
X-GitHub-Login: kranurag7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anurag <contact.anurag7@gmail.com>

Update formatting

Co-authored-by: Emily <git@emilylange.de>

use on with GO111MODULE

Co-authored-by: Emily <git@emilylange.de>

Move to nix default (CGO)

Co-authored-by: Emily <git@emilylange.de>
---
 .../networking/cluster/falcoctl/default.nix   | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/falcoctl/default.nix

diff --git a/pkgs/applications/networking/cluster/falcoctl/default.nix b/pkgs/applications/networking/cluster/falcoctl/default.nix
new file mode 100644
index 000000000000..3b6be17357b1
--- /dev/null
+++ b/pkgs/applications/networking/cluster/falcoctl/default.nix
@@ -0,0 +1,29 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "falcoctl";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "falcosecurity";
+    repo = "falcoctl";
+    rev = "v${version}";
+    hash = "sha256-+6q7U/ipyIuoOPVo+yFuj2r3WAA2AozSqxjj4f5of68=";
+  };
+
+  vendorHash = "sha256-12n5OZtrPSl+XUm+wsaTI5SVfJz/aGEhNQdMyEOGhkw=";
+
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/falcosecurity/falcoctl/cmd/version.semVersion=${version}"
+  ];
+
+  meta = with lib; {
+    description = "Administrative tooling for Falco";
+    homepage = "https://github.com/falcosecurity/falcoctl";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ developer-guy kranurag7 LucaGuerra ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 422b07501ecb..9d9f21a08676 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30381,6 +30381,8 @@ with pkgs;
 
   f1viewer = callPackage ../applications/video/f1viewer { };
 
+  falcoctl = callPackage ../applications/networking/cluster/falcoctl { };
+
   faircamp = callPackage ../applications/misc/faircamp { };
 
   famistudio = callPackage ../applications/audio/famistudio { };
