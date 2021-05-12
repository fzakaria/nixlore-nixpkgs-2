From: "Bryan A. S" <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] popeye: 0.9.0 -> 0.9.2
Date: Wed, 12 May 2021 01:42:45 +0000
Message-ID: <122664.patch.e956f890f2c4@nixpkgs.nixlore.dev>
In-Reply-To: <122664@nixpkgs.nixlore.dev>
References: <122664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122664/commits/e956f890f2c48a9e7d378723c08f5daeadc66232
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update, refactor and enable tests

Signed-off-by: Bryan A. S <bryanasdev000@gmail.com>
---
 .../networking/cluster/popeye/default.nix             | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/cluster/popeye/default.nix b/pkgs/applications/networking/cluster/popeye/default.nix
index 89802f12be5e..67fde535f56a 100644
--- a/pkgs/applications/networking/cluster/popeye/default.nix
+++ b/pkgs/applications/networking/cluster/popeye/default.nix
@@ -2,26 +2,25 @@
 
 buildGoModule rec {
   pname = "popeye";
-  version = "0.9.0";
+  version = "0.9.2";
 
   src = fetchFromGitHub {
     rev = "v${version}";
     owner = "derailed";
     repo = "popeye";
-    sha256 = "1rslmcdjs53zvv0xaf00vxqsfc3jh2p584j3q6nfgrghc978xmpf";
+    sha256 = "sha256-GSH9q0hnyuGiJAdbFWKbaaYoHKl4e0SNmBkOvpn5a6s=";
   };
 
   buildFlagsArray = ''
     -ldflags=
       -s -w
       -X github.com/derailed/popeye/cmd.version=${version}
-      -X github.com/derailed/popeye/cmd.commit=022c3104b642aab6bdb287468fb79068a33e1b0d
-      -X github.com/derailed/popeye/cmd.date=2020-10-31T16:44:45Z
+      -X github.com/derailed/popeye/cmd.commit=${version}
   '';
 
-  vendorSha256 = "08195dnka7rs38py3kjii9zh9nifg2fnbi1wzjl0pc38i2bbrz0k";
+  vendorSha256 = "sha256-pK04vGL9Izv1aK8UA+/3lSt/SjLyckjnfSCrOalRj3c=";
 
-  doCheck = false;
+  doCheck = true;
 
   meta = with lib; {
     description = "A Kubernetes cluster resource sanitizer";
