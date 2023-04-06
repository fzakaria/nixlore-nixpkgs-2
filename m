From: "2gn" <101851090+2gn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshed: init at 1.2.0
Date: Thu, 06 Apr 2023 04:32:48 +0000
Message-ID: <224942.patch.8ce92dea7209@nixpkgs.nixlore.dev>
In-Reply-To: <224942@nixpkgs.nixlore.dev>
References: <224942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224942/commits/8ce92dea7209393986391ff8aa363696c872909b
X-GitHub-Login: 2gn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added postinstallation fixup to rename cmd to sshed
---
 pkgs/tools/misc/sshed/default.nix | 27 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/misc/sshed/default.nix

diff --git a/pkgs/tools/misc/sshed/default.nix b/pkgs/tools/misc/sshed/default.nix
new file mode 100644
index 000000000000..d9a1fcadbd41
--- /dev/null
+++ b/pkgs/tools/misc/sshed/default.nix
@@ -0,0 +1,27 @@
+{ lib, fetchFromGitHub, buildGoModule }:
+
+buildGoModule rec {
+  pname = "sshed";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "trntv";
+    repo = "sshed";
+    rev = version;
+    sha256 =  "sha256-y8IQzOGs78T44jLcNNjPlfopyptX3Mhv2LdawqS1T+U=";
+  };
+
+  vendorHash = "sha256-21Vh5Zaja5rx9RVCTFQquNvMNvaUlUV6kfhkIvXwbVw=";
+
+  preInstall = ''
+    mv "$GOPATH/bin/cmd" "$GOPATH/bin/sshed"
+  '';
+
+  meta = with lib; {
+    description = "ssh config editor and bookmarks manager";
+    homepage = "https://github.com/trntv/sshed";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ _2gn ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b72f6026898..c3828770f688 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12274,6 +12274,8 @@ with pkgs;
 
   ssh-askpass-fullscreen = callPackage ../tools/networking/ssh-askpass-fullscreen { };
 
+  sshed = callPackage ../tools/misc/sshed { };
+
   sshguard = callPackage ../tools/security/sshguard { };
 
   sshping = callPackage ../tools/networking/sshping { };
