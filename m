From: "Andreas" <hamburger1984@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Oh-My-Posh: init at 7.93.1
Date: Sun, 29 May 2022 14:03:09 +0000
Message-ID: <175299.patch.17f5b2dcdf53@nixpkgs.nixlore.dev>
In-Reply-To: <175299@nixpkgs.nixlore.dev>
References: <175299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175299/commits/17f5b2dcdf5326813aa26982c23d30bd3f79bbdd
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/oh-my-posh/default.nix | 29 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/tools/misc/oh-my-posh/default.nix

diff --git a/pkgs/tools/misc/oh-my-posh/default.nix b/pkgs/tools/misc/oh-my-posh/default.nix
new file mode 100644
index 000000000000..1d4c41e8f86d
--- /dev/null
+++ b/pkgs/tools/misc/oh-my-posh/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "oh-my-posh";
+  version = "7.93.1";
+
+  src = fetchFromGitHub {
+    owner = "JanDeDobbeleer";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-sldYhha1FD4IJnOE/4gjFW66zzC0NRUADjxg2otkJMg=";
+  };
+
+  modRoot = "src/";
+
+  vendorSha256 = "sha256-trG+w+xUlfsBkMfkM7vRxO41vXdymPFp5IYILR7hlQc=";
+
+  meta = with lib; {
+    description = "A prompt theme engine for any shell.";
+    homepage = "https://ohmyposh.dev";
+    changelog = "https://github.com/JanDeDobbeleer/oh-my-posh/releases/tag/v${version}";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    mainProgram = "oh-my-posh";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 14c0f8d777da..5e1992601104 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24662,6 +24662,8 @@ with pkgs;
 
   office-code-pro = callPackage ../data/fonts/office-code-pro { };
 
+  oh-my-posh = callPackage ../tools/misc/oh-my-posh { };
+
   oldstandard = callPackage ../data/fonts/oldstandard { };
 
   oldsindhi = callPackage ../data/fonts/oldsindhi { };
