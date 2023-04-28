From: "Joseph LaFreniere" <joseph@lafreniere.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-codeartifact-proxy: init at 0.5.1
Date: Fri, 28 Apr 2023 06:35:53 +0000
Message-ID: <228654.patch.d0c8d73266c0@nixpkgs.nixlore.dev>
In-Reply-To: <228654@nixpkgs.nixlore.dev>
References: <228654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228654/commits/d0c8d73266c0080f3a6b93fa18c769922a3c099c
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 .../aw/aws-codeartifact-proxy/package.nix     | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/aw/aws-codeartifact-proxy/package.nix

diff --git a/pkgs/by-name/aw/aws-codeartifact-proxy/package.nix b/pkgs/by-name/aw/aws-codeartifact-proxy/package.nix
new file mode 100644
index 000000000000..1c6f3db87cba
--- /dev/null
+++ b/pkgs/by-name/aw/aws-codeartifact-proxy/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "aws-codeartifact-proxy";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "sktan";
+    repo = "aws-codeartifact-proxy";
+    rev = "v${version}";
+    hash = "sha256-289iYPI8J64nRa0PTf47/FQAEqA+rTzalz6S71vFLzs=";
+  };
+  sourceRoot = "${src.name}/src";
+
+  vendorHash = "sha256-3MO+mRCstXw0FfySiyMSs1vaao7kUYIyJB2gAp1IE48=";
+
+  meta = {
+    description = "AWS CodeArtifact proxy to allow unauthenticated read access";
+    homepage = "https://github.com/sktan/aws-codeartifact-proxy";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lafrenierejm ];
+    mainProgram = "aws-codeartifact-proxy";
+  };
+}
