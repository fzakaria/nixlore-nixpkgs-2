From: =?utf-8?q?Fabian_Deifu=C3=9F?= <deifussfabian@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ory-kratos: init at v0.10.1
Date: Sun, 16 Oct 2022 00:32:49 +0000
Message-ID: <196220.patch.ba696e3684db@nixpkgs.nixlore.dev>
In-Reply-To: <196220@nixpkgs.nixlore.dev>
References: <196220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196220/commits/ba696e3684dbe2c3641839da1270947584856f69
X-GitHub-Login: fabius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     |  5 ++++
 pkgs/servers/ory-kratos/default.nix | 41 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 3 files changed, 48 insertions(+)
 create mode 100644 pkgs/servers/ory-kratos/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0a0de3d980ad..06d133e5bf2e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15636,4 +15636,9 @@
     github = "quasigod-io";
     githubId = 62124625;
   };
+  fabius = {
+    name = "Fabian Deifuß";
+    email = "deifussfabian@icloud.com";
+    github = "fabius";
+  };
 }
diff --git a/pkgs/servers/ory-kratos/default.nix b/pkgs/servers/ory-kratos/default.nix
new file mode 100644
index 000000000000..6b1f171ccc68
--- /dev/null
+++ b/pkgs/servers/ory-kratos/default.nix
@@ -0,0 +1,41 @@
+{ lib, fetchFromGitHub, stdenv, pkgs }:
+
+stdenv.mkDerivation rec {
+  name = "ory-kratos";
+  version = "0.10.1";
+
+  src = fetchFromGitHub {
+    rev = "v${version}";
+    owner = "ory";
+    repo = "kratos";
+    sha256 = "sha256-Ld2N7w9jQLkzCww1Sex5nEBZf6e9XIUnbfPOjcFAYQA=";
+  };
+
+  buildInputs = [ pkgs.go ];
+
+  buildPhase = ''
+    export HOME=$TMPDIR
+    export CGO_ENABLED=0
+    go build -o bin/kratos main.go
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp bin/kratos $out/bin/kratos
+  '';
+
+  postInstall = ''
+    installShellCompletion --cmd kratos \
+      --bash <($out/bin/kratos completion bash) \
+      --fish <($out/bin/kratos completion fish) \
+      --zsh <($out/bin/kratos completion zsh)
+  '';
+
+  meta = with lib; {
+    description = "Next-gen identity server";
+    homepage = "https://www.ory.sh/kratos/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ fabius ];
+    platforms = platforms.darwin ++ platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7063674249b9..7229c3b4e81a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23625,6 +23625,8 @@ with pkgs;
 
   openxr-loader = callPackage ../development/libraries/openxr-loader { };
 
+  ory-kratos = callPackage ../servers/ory-kratos { };
+
   osrm-backend = callPackage ../servers/osrm-backend { };
 
   oven-media-engine = callPackage ../servers/misc/oven-media-engine { };
