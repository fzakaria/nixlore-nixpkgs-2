From: "Sebastian Wendel" <nix@sourceindex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] osh-tool: init at 0.2.0
Date: Fri, 21 Oct 2022 15:11:07 +0000
Message-ID: <197076.patch.d191dc4ff743@nixpkgs.nixlore.dev>
In-Reply-To: <197076@nixpkgs.nixlore.dev>
References: <197076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197076/commits/d191dc4ff74390a1ddeb287355af2a402ec5cd91
X-GitHub-Login: SebastianWendel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/osh-tool/default.nix | 34 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/tools/osh-tool/default.nix

diff --git a/pkgs/development/tools/osh-tool/default.nix b/pkgs/development/tools/osh-tool/default.nix
new file mode 100644
index 000000000000..93e0943a6ba2
--- /dev/null
+++ b/pkgs/development/tools/osh-tool/default.nix
@@ -0,0 +1,34 @@
+{ lib, nimPackages, fetchFromGitHub, nim }:
+
+nimPackages.buildNimPackage rec {
+  pname = "osh-tool";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "hoijui";
+    repo = pname;
+    rev = "55c736b346d438dab6e3ab652ec15ee7e10847aa";
+    hash = "sha256-BDuMWpu/l+q0wJEv36LXXDOI2b0Fu6OHrf5ebV4cFt0=";
+    fetchSubmodules = true;
+  };
+
+  buildInputs = with nimPackages; [ unicodedb docopt regex result shell ];
+
+  nimBinOnly = true;
+
+  preBuild = ''
+    mv src/main.nim src/osh.nim
+    substituteInPlace osh_tool.nimble \
+      --replace 'binDir = "build"' 'srcDir = "src"' \
+      --replace 'namedBin["src/main"] = "osh"' 'bin = @["osh"]'
+  '';
+
+  meta = with lib; {
+    description =
+      "A Tool for managing Open Source Hardware projects, taking care of meta-data and keeping the structure clean";
+    homepage = "https://github.com/hoijui/osh-tool";
+    license = lib.licenses.agpl3;
+    mainProgram = "osh";
+    maintainers = with maintainers; [ sourceindex ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d8fc9a535480..d875d419ac71 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10028,6 +10028,8 @@ with pkgs;
 
   os-prober = callPackage ../tools/misc/os-prober {};
 
+  osh-tool = callPackage ../development/tools/osh-tool {};
+
   oshka = callPackage ../development/tools/oshka {};
 
   osl = libsForQt5.callPackage ../development/compilers/osl {
