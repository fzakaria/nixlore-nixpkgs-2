From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] shaq: init at 0.0.1
Date: Sun, 03 Sep 2023 14:02:50 +0000
Message-ID: <253135.patch.037639761100@nixpkgs.nixlore.dev>
In-Reply-To: <253135@nixpkgs.nixlore.dev>
References: <253135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253135/commits/037639761100817b4e4a4717c23f1e1266a09db4
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/woodruffw/shaq
---
 pkgs/tools/audio/shaq/default.nix | 64 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/tools/audio/shaq/default.nix

diff --git a/pkgs/tools/audio/shaq/default.nix b/pkgs/tools/audio/shaq/default.nix
new file mode 100644
index 0000000000000..5c281e670ee4f
--- /dev/null
+++ b/pkgs/tools/audio/shaq/default.nix
@@ -0,0 +1,64 @@
+{ lib
+, python3
+, fetchFromGitHub
+, ffmpeg
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "shaq";
+  version = "0.0.1";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "woodruffw";
+    repo = "shaq";
+    rev = "v${version}";
+    hash = "sha256-RF606Aeskqbx94H5ivd+RJ+Hk0iYsds/PUY8TZqirs4=";
+  };
+
+  nativeBuildInputs = [
+    python3.pkgs.flit-core
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    pyaudio
+    pydub
+    rich
+    shazamio
+  ];
+
+  passthru.optional-dependencies = with python3.pkgs; {
+    dev = [
+      build
+      shaq
+    ];
+    lint = [
+      black
+      mypy
+      ruff
+    ];
+    test = [
+      pretend
+      pytest
+      pytest-cov
+    ];
+  };
+
+  pythonImportsCheck = [ "shaq" ];
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ ffmpeg ])
+  ];
+
+  meta = with lib; {
+    description = "A CLI client for Shazam";
+    homepage = "https://github.com/woodruffw/shaq";
+    changelog = "https://github.com/woodruffw/shaq/releases/tag/${src.rev}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ figsoda ];
+    mainProgram = "shaq";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 44986968eea25..6b94874194654 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25195,6 +25195,8 @@ with pkgs;
     inherit (skawarePackages) cleanPackaging;
   };
 
+  shaq = callPackage ../tools/audio/shaq { };
+
   slang = callPackage ../development/libraries/slang { };
 
   slibGuile = callPackage ../development/libraries/slib {
