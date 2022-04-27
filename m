From: "ShrykeWindgrace" <shryke.windgrace@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oh-my-posh: init at 8.29.4
Date: Wed, 27 Apr 2022 15:07:37 +0000
Message-ID: <170641.patch.a7212f5f8555@nixpkgs.nixlore.dev>
In-Reply-To: <170641@nixpkgs.nixlore.dev>
References: <170641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170641/commits/a7212f5f85554c651717919b28b9f8acaf271982
X-GitHub-Login: ShrykeWindgrace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/oh-my-posh/default.nix | 38 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/tools/misc/oh-my-posh/default.nix

diff --git a/pkgs/tools/misc/oh-my-posh/default.nix b/pkgs/tools/misc/oh-my-posh/default.nix
new file mode 100644
index 000000000000..1a371f483383
--- /dev/null
+++ b/pkgs/tools/misc/oh-my-posh/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, fetchFromGitHub
+, buildGoModule
+, stdenv
+}:
+
+buildGoModule rec {
+  pname = "oh-my-posh";
+  version = "8.29.4";
+
+  src = fetchFromGitHub {
+    owner = "JanDeDobbeleer";
+    repo = "oh-my-posh";
+    rev = "v${version}";
+    sha256 = "u6xZJ+XVzAtY9UNqdpKRdeBqo99r1b3Riph/6KzHYaI=";
+  };
+  modRoot = "./src";
+  vendorSha256 = "t4FpvXsGVsTYoGM8wY2JelscnlmDzrLMPYk7zGUfo58=";
+
+  ldflags = [ "-a" "-s" "-w" "-X" "main.Version=${version}" "-extldflags" ''"-static"'' ];
+
+  tags = [ "netgo" "osusergo" "static_build" ];
+
+  postInstall = ''
+    mkdir -p $out
+    cp -r ${src}/themes $out
+  '';
+
+  meta = with lib; {
+    description = "A prompt theme engine for any shell";
+    homepage = "https://ohmyposh.dev/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ shrykewindgrace ];
+    # it should work on darwin, too, but I do not have the expertise to make it work on nix
+    # it has something to do with -lpthread
+    broken = stdenv.isDarwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a60451f4d1a8..986e4bd8f2c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9266,6 +9266,8 @@ with pkgs;
 
   ogdf = callPackage ../development/libraries/ogdf { };
 
+  oh-my-posh = callPackage ../tools/misc/oh-my-posh { };
+
   oh-my-zsh = callPackage ../shells/zsh/oh-my-zsh { };
 
   ola = callPackage ../applications/misc/ola { };
