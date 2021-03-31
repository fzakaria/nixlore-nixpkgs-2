From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] awscli: 1.19.40 -> 1.19.41
Date: Wed, 31 Mar 2021 15:39:55 +0000
Message-ID: <118149.c811165429@nixpkgs.nixlore.dev>
In-Reply-To: <118149@nixpkgs.nixlore.dev>
References: <118149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118149#issuecomment-811165429
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does zsh autocompletion work for people ? it doesn't for me.

I've started a patch but haaven't finished yet
```
diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix                                                                                                                                                                        
index 1f5ff48d25a..5a2feb4a598 100644                                                                                                                                                                                                                           
--- a/pkgs/tools/admin/awscli2/default.nix                                                                                                                                                                                                                      
+++ b/pkgs/tools/admin/awscli2/default.nix                                                                                                                                                                                                                      
@@ -1,4 +1,4 @@                                                                                                                                                                                                                                                 
-{ lib, python3, groff, less, fetchFromGitHub }:                                                                                                                                                                                                                
+{ lib, python3, groff, less, fetchFromGitHub, installShellFiles }:                                                                                                                                                                                             
 let
   py = python3.override {
     packageOverrides = self: super: {
@@ -44,6 +44,10 @@ with py.pkgs; buildPythonApplication rec {                                                                                                                                                                                                   
   # No tests included
   doCheck = false;

+  nativeBuildInputs = [                                                                                                                                                                                                                                        
+    installShellFiles                                                                                                                                                                                                                                          
+  ];                                                                                                                                                                                                                                                           
+                                                                                                                                                                                                                                                               
   propagatedBuildInputs = [
     bcdoc
     botocore
@@ -66,12 +70,15 @@ with py.pkgs; buildPythonApplication rec {                                                                                                                                                                                                  
     mkdir -p $out/${python3.sitePackages}/awscli/data
     ${python3.interpreter} scripts/gen-ac-index --index-location $out/${python3.sitePackages}/awscli/data/ac.index

-    mkdir -p $out/share/bash-completion/completions                                                                                                                                                                                                            
-    echo "complete -C $out/bin/aws_completer aws" > $out/share/bash-completion/completions/aws                                                                                                                                                                 
-                                                                                                                                                                                                                                                               
-    mkdir -p $out/share/zsh/site-functions                                                                                                                                                                                                                     
-    mv $out/bin/aws_zsh_completer.sh $out/share/zsh/site-functions                                                                                                                                                                                             
+    # mkdir -p $out/share/bash-completion/completions                                                                                                                                                                                                          
+    # echo "complete -C $out/bin/aws_completer aws" > $TMPDIR/aws                                                                                                                                                                                              
+    # installShellCompletion --bash --name _aws $out/share/bash-completion/completions/aws                                                                                                                                                                     

+    # mkdir -p $out/share/zsh/site-functions                                                                                                                                                                                                                   
+    # mv $out/bin/aws_zsh_completer.sh $out/share/zsh/site-functions                                                                                                                                                                                           
+    installShellCompletion --name _aws \                                                                                                                                                                                                                       
+      --bash <(echo "complete -C $out/bin/aws_completer aws") \                                                                                                                                                                                                
+      --zsh <(cat $out/bin/aws_zsh_completer.sh)                                                                                                                                                                                                               
     rm $out/bin/aws.cmd
   '';
   ```
