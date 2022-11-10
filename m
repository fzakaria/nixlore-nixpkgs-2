From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jump: 0.41.0 -> 0.51.0
Date: Thu, 10 Nov 2022 08:00:17 +0000
Message-ID: <200485.patch.fdddc8baedc0@nixpkgs.nixlore.dev>
In-Reply-To: <200485@nixpkgs.nixlore.dev>
References: <200485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200485/commits/fdddc8baedc04adc4611059a18c2d026947db48a
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/jump/default.nix | 24 +++++++++---------------
 1 file changed, 9 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/system/jump/default.nix b/pkgs/tools/system/jump/default.nix
index 0061a3d7c88a..31b3cae44607 100644
--- a/pkgs/tools/system/jump/default.nix
+++ b/pkgs/tools/system/jump/default.nix
@@ -1,30 +1,24 @@
-{ buildGoModule, fetchFromGitHub, lib }:
+{ buildGoModule, fetchFromGitHub, lib, installShellFiles }:
 
 buildGoModule rec {
   pname = "jump";
-  version = "0.41.0";
+  version = "0.51.0";
 
   src = fetchFromGitHub {
     owner = "gsamokovarov";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-nI4n1WxgdGGP822APBOLZ5lNkjwL1KfP5bKUxfvXdnE=";
+    sha256 = "sha256-nlCuotEiAX2+xx7T8jWZo2p4LNLhWXDdcU6DxJprgx0=";
   };
 
-  vendorSha256 = null;
+  vendorSha256 = "sha256-nMUqZWdq//q/DNthvpKiYLq8f95O0QoItyX5w4vHzSA=";
 
-  doCheck = false;
+  nativeBuildInputs = [ installShellFiles ];
 
-  outputs = [ "out" "man"];
-  postInstall = ''
-    install -D --mode=444 man/j.1 man/jump.1 -t $man/man/man1/
+  ldflags = [ "-s" "-w" ];
 
-    # generate completion scripts for jump
-    export HOME="$NIX_BUILD_TOP"
-    mkdir -p $out/share/{bash-completion/completions,fish/vendor_completions.d,zsh/site-functions}
-    $out/bin/jump shell bash > "$out/share/bash-completion/completions/jump"
-    $out/bin/jump shell fish > $out/share/fish/vendor_completions.d/jump.fish
-    $out/bin/jump shell zsh > $out/share/zsh/site-functions/_jump
+  postInstall = ''
+    installManPage man/j.1 man/jump.1
   '';
 
   meta = with lib; {
@@ -36,6 +30,6 @@ buildGoModule rec {
     '';
     homepage = "https://github.com/gsamokovarov/jump";
     license = licenses.mit;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ aaronjheng ];
   };
 }
