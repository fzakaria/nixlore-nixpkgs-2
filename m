From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.tokenize-rt: init at 4.0.0
Date: Wed, 18 Nov 2020 12:28:36 +0000
Message-ID: <104156.patch.1bc87360de35@nixpkgs.nixlore.dev>
In-Reply-To: <104156@nixpkgs.nixlore.dev>
References: <104156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104156/commits/1bc87360de359858ddfd9b6459a0c7ef51ab3f65
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tokenize-rt/default.nix    | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/tokenize-rt/default.nix

diff --git a/pkgs/development/python-modules/tokenize-rt/default.nix b/pkgs/development/python-modules/tokenize-rt/default.nix
new file mode 100644
index 000000000000..3b53c004230f
--- /dev/null
+++ b/pkgs/development/python-modules/tokenize-rt/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, isPy27
+, fetchFromGitHub
+, buildPythonPackage
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "tokenize-rt";
+  version = "4.0.0";
+  disabled = isPy27;
+
+  src = fetchFromGitHub {
+    owner = "asottile";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0hd08lyh6bl92lpf4pswz28134dwzv5254myzxymlvpf9wnck9fm";
+  };
+
+  checkInputs = [ pytestCheckHook ];
+
+  meta = with lib; {
+    homepage = "https://github.com/asottile/tokenize-rt";
+    description = "This library is useful if you're writing a refactoring tool based on the python tokenization.";
+    platforms = with platforms; linux ++ darwin;
+    license = licenses.mit;
+    maintainers = with maintainers; [ veehaitch ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ae79ca29f696..280e54a2b329 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7230,6 +7230,8 @@ in {
 
   toggl-cli = callPackage ../development/python-modules/toggl-cli { };
 
+  tokenize-rt = callPackage ../development/python-modules/tokenize-rt { };
+
   tokenizers = disabledIf (!isPy3k) (toPythonModule (callPackage ../development/python-modules/tokenizers { }));
 
   tokenlib = callPackage ../development/python-modules/tokenlib { };
