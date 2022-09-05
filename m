From: "Andrei Boar" <andrey.boar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] parent 3c0c2a1b87a8988236ecb77acbbcaf111401fbc4 author Andrei Boar <andrey.boar@gmail.com> 1662371036 +0300 committer Andrei Boar <andrey.boar@gmail.com> 1662451006 +0300
Date: Mon, 05 Sep 2022 09:55:14 +0000
Message-ID: <189832.patch.16f6463c6c09@nixpkgs.nixlore.dev>
In-Reply-To: <189832@nixpkgs.nixlore.dev>
References: <189832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189832/commits/16f6463c6c095c775a7301f88c7a9ac7ba1e8ea6
X-GitHub-Login: zuzuleinen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bob: init at 0.5.3

bob remove trailing whitespace

bob: update rev to match github

bob: remove unintentional changes

bob: add comment to explain why tests are disabled

bob: exclude tui-example

bob: remove git

bob: change sha256 to hash

bob: change vendorSha256 to vendorHash

bob: add zuzuleinen to maintainers

bob: add ldflags to add version + CGO_ENABLED = 0
---
 maintainers/maintainer-list.nix               |  6 ++++
 .../tools/build-managers/bob/default.nix      | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/tools/build-managers/bob/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1f61c1c68218..e2ec65c78e77 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15196,4 +15196,10 @@
       fingerprint = "7B9E E848 D074 AE03 7A0C  651A 8ED4 DEF7 375A 30C8";
     }];
   };
+  zuzuleinen = {
+      email = "andrey.boar@gmail.com";
+      name = "Andrei Boar";
+      github = "zuzuleinen";
+      githubId = 944919;
+  };
 }
diff --git a/pkgs/development/tools/build-managers/bob/default.nix b/pkgs/development/tools/build-managers/bob/default.nix
new file mode 100644
index 000000000000..233ce796f24f
--- /dev/null
+++ b/pkgs/development/tools/build-managers/bob/default.nix
@@ -0,0 +1,33 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "bob";
+  version = "0.5.3";
+
+  src = fetchFromGitHub {
+    owner = "benchkram";
+    repo = pname;
+    rev = "${version}";
+    hash = "sha256-JG1fysCqqd/MwpNhKJwLr4cTGq4/88f9OMMapb+r3bc=";
+  };
+
+  CGO_ENABLED = 0;
+
+  ldflags = ["-s" "-w" "-X main.Version=${version}"];
+
+  vendorHash = "sha256-R+zXGR5isoo76oc4lsFf9uCM0Kyi8dQiKEg4BUxtv+k=";
+
+  excludedPackages = ["example/server-db" "test/e2e" "tui-example"];
+
+  # tests require network access
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A build system for microservices";
+    homepage    = "https://bob.build";
+    license     = licenses.asl20;
+    platforms   = platforms.unix;
+    maintainers = with maintainers; [ zuzuleinen ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f02222830f17..adaf28406e45 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15845,6 +15845,8 @@ with pkgs;
     wxGTK = wxGTK30;
   };
 
+  bob  = callPackage ../development/tools/build-managers/bob { };
+
   buck = callPackage ../development/tools/build-managers/buck { };
 
   build2 = callPackage ../development/tools/build-managers/build2 {
