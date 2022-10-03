From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] src-cli: init at 4.0.0
Date: Mon, 03 Oct 2022 07:52:23 +0000
Message-ID: <194187.patch.21c3a4971e40@nixpkgs.nixlore.dev>
In-Reply-To: <194187@nixpkgs.nixlore.dev>
References: <194187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194187/commits/21c3a4971e40c4b4e8736fc42b04514cf69b613e
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/src-cli/default.nix            | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/tools/misc/src-cli/default.nix

diff --git a/pkgs/development/tools/misc/src-cli/default.nix b/pkgs/development/tools/misc/src-cli/default.nix
new file mode 100644
index 000000000000..01f310dc934f
--- /dev/null
+++ b/pkgs/development/tools/misc/src-cli/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "src-cli";
+  version = "4.0.0";
+
+  src = fetchFromGitHub {
+    owner = "sourcegraph";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-cd96ddFtPOMATI0MEMFH399/y7SZeASetVhvRt0P38A=";
+  };
+
+  vendorSha256 = "sha256-ll/Q7hZJngOGG/Jl79KvEIHQ+ARDxFD7KHY3nSokRi0=";
+
+  subPackages = [ "cmd/src" ];
+
+  CGO_ENABLED = 0;
+
+  ldflags = [ "-X github.com/sourcegraph/src-cli/internal/version.BuildTag=${version}" ];
+
+  meta = with lib; {
+    description = "Command line interface to Sourcegraph";
+    homepage = "https://github.com/sourcegraph/src-cli";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ dit7ya ];
+    mainProgram = "src";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d58ecb7625b5..15d11ba9814b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21959,6 +21959,8 @@ with pkgs;
 
   sratom = callPackage ../development/libraries/audio/sratom { };
 
+  src-cli = callPackage ../development/tools/misc/src-cli { };
+
   srm = callPackage ../tools/security/srm { };
 
   srt = callPackage ../development/libraries/srt { };
