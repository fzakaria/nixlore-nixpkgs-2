From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-convert: add a plugin for kubectl.
Date: Mon, 13 Jun 2022 10:20:48 +0000
Message-ID: <177498.c1153739747@nixpkgs.nixlore.dev>
In-Reply-To: <177498@nixpkgs.nixlore.dev>
References: <177498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177498#issuecomment-1153739747
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd just add this to `kubectl` rather than having a separate derivation. 

e.g.
```diff
diff --git a/pkgs/applications/networking/cluster/kubernetes/kubectl.nix b/pkgs/applications/networking/cluster/kubernetes/kubectl.nix
index ae8db695b9f..ffdc40df310 100644
--- a/pkgs/applications/networking/cluster/kubernetes/kubectl.nix
+++ b/pkgs/applications/networking/cluster/kubernetes/kubectl.nix
@@ -15,11 +15,14 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "man" ];
 
-  WHAT = "cmd/kubectl";
+  WHAT = lib.concatStringsSep " " [
+    "cmd/kubectl"
+    "cmd/kubectl-convert"
+  ];
 
   installPhase = ''
     runHook preInstall
-    install -D _output/local/go/bin/kubectl -t $out/bin
+    install -D _output/local/go/bin/* -t $out/bin
 
     installManPage docs/man/man1/kubectl*
 
```
