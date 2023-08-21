From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildkite-agent-metrics: 5.2.1 -> 5.7.0
Date: Mon, 21 Aug 2023 08:57:55 +0000
Message-ID: <250518.patch.8dbae7748156@nixpkgs.nixlore.dev>
In-Reply-To: <250518@nixpkgs.nixlore.dev>
References: <250518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250518/commits/8dbae77481560d21fc70901d478681c4cedf01e8
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../buildkite-agent-metrics/default.nix         | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/servers/monitoring/buildkite-agent-metrics/default.nix b/pkgs/servers/monitoring/buildkite-agent-metrics/default.nix
index 8112feb75fed..e4cdb6159685 100644
--- a/pkgs/servers/monitoring/buildkite-agent-metrics/default.nix
+++ b/pkgs/servers/monitoring/buildkite-agent-metrics/default.nix
@@ -1,11 +1,10 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
-, fetchpatch
 }:
 buildGoModule rec {
   pname = "buildkite-agent-metrics";
-  version = "5.2.1";
+  version = "5.7.0";
 
   outputs = [ "out" "lambda" ];
 
@@ -13,20 +12,10 @@ buildGoModule rec {
     owner = "buildkite";
     repo = "buildkite-agent-metrics";
     rev = "v${version}";
-    sha256 = "XZYVCSJ/DIwoLrz37aQ3yW3RUhOhorY8L1AsAWxywcg=";
+    hash = "sha256-+DK8OP/rOWIBw+5Fprd5gzFo1rJDkDt4G20iUVmrfLw=";
   };
 
-  vendorSha256 = "UIkU3i45IEXWHdiakTj7f4W9kR49k4A93msfkqeXmQQ=";
-
-  patches = [
-    # Necessary to support passing the agent token in an env var, rather than on
-    # the command line. Should be removed upon the next release.
-    (fetchpatch {
-      name = "BUILDKITE_AGENT_TOKEN-env-var.patch";
-      url = "https://github.com/buildkite/buildkite-agent-metrics/commit/6c40b478b95f0e05fc12b87158222a9ff68169e0.patch";
-      sha256 = "Y4m9qGyPIROSqOY6G6xRQfFENEG4bFF3q5dZcHI4XiY=";
-    })
-  ];
+  vendorHash = "sha256-QfvHTJQEG5nvJy5ZZ9c66JYWMcR9Irow8OOyqDDjQN0=";
 
   postInstall = ''
     mkdir -p $lambda/bin
