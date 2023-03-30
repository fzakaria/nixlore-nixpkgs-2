From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "terraform: add completion"
Date: Thu, 30 Mar 2023 22:21:09 +0000
Message-ID: <223973.patch.ba41e8c3b017@nixpkgs.nixlore.dev>
In-Reply-To: <223973@nixpkgs.nixlore.dev>
References: <223973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223973/commits/ba41e8c3b017e719a644e55b42ab95a11004d176
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 701f8d5f6d67a3dd3db7091ca59c0274839a60a0.

doesn't work
---
 .../networking/cluster/terraform/default.nix  | 52 +++++++------------
 1 file changed, 19 insertions(+), 33 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
index 4fc379ae2384..215e3a781866 100644
--- a/pkgs/applications/networking/cluster/terraform/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/default.nix
@@ -9,7 +9,6 @@
 , writeText
 , terraform-providers
 , fetchpatch
-, installShellFiles
 }:
 
 let
@@ -29,38 +28,12 @@ let
 
       ldflags = [ "-s" "-w" ];
 
-      subPackages = [ "." ];
-
       postConfigure = ''
         # speakeasy hardcodes /bin/stty https://github.com/bgentry/speakeasy/issues/22
         substituteInPlace vendor/github.com/bgentry/speakeasy/speakeasy_unix.go \
           --replace "/bin/stty" "${coreutils}/bin/stty"
       '';
 
-      nativeBuildInputs = [ installShellFiles ];
-
-      preCheck = ''
-        export HOME=$TMPDIR
-        export TF_SKIP_REMOTE_TESTS=1
-      '';
-
-      # https://github.com/posener/complete/blob/9a4745ac49b29530e07dc2581745a218b646b7a3/cmd/install/bash.go#L8
-      completionBash = "complete -C terraform terraform\n";
-      # https://github.com/posener/complete/blob/9a4745ac49b29530e07dc2581745a218b646b7a3/cmd/install/zsh.go
-      completionZsh =  "complete -C terraform terraform\n";
-      # https://github.com/posener/complete/blob/9a4745ac49b29530e07dc2581745a218b646b7a3/cmd/install/fish.go#L56
-      completionFish = ''
-        function __complete_terraform
-            set -lx COMP_LINE (commandline -cp)
-            test -z (commandline -ct)
-            and set COMP_LINE "$COMP_LINE "
-            terraform
-        end
-        complete -f -c terraform -a "(__complete_terraform)"
-      '';
-
-      passAsFile = [ "completionBash" "completionZsh" "completionFish" ];
-
       postInstall = ''
         # remove all plugins, they are part of the main binary now
         for i in $out/bin/*; do
@@ -68,19 +41,32 @@ let
             rm "$i"
           fi
         done
+      '';
 
-        installShellCompletion --bash --name terraform $completionBashPath
-        installShellCompletion --zsh --name terraform $completionZshPath
-        installShellCompletion --fish --name terraform $completionFishPath
+      preCheck = ''
+        export HOME=$TMPDIR
+        export TF_SKIP_REMOTE_TESTS=1
       '';
 
-      meta = {
+      subPackages = [ "." ];
+
+      meta = with lib; {
         description =
           "Tool for building, changing, and versioning infrastructure";
         homepage = "https://www.terraform.io/";
         changelog = "https://github.com/hashicorp/terraform/blob/v${version}/CHANGELOG.md";
-        license = lib.licenses.mpl20;
-        maintainers = with lib.maintainers; [ Chili-Man babariviere kalbasit marsam maxeaubrey techknowlogick timstott zimbatm zowoq ];
+        license = licenses.mpl20;
+        maintainers = with maintainers; [
+          Chili-Man
+          babariviere
+          kalbasit
+          marsam
+          maxeaubrey
+          timstott
+          zimbatm
+          zowoq
+          techknowlogick
+        ];
       };
     } // attrs');
 
