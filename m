From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-convert: add a plugin for kubectl.
Date: Mon, 13 Jun 2022 10:57:43 +0000
Message-ID: <177498.c1153772672@nixpkgs.nixlore.dev>
In-Reply-To: <177498@nixpkgs.nixlore.dev>
References: <177498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177498#issuecomment-1153772672
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see a problem with that, `kubernetes` / `kubectl` is complicated enough without adding another derivation. 

We could put `convert` in a separate output so it isn't installed by default?

```diff
diff --git a/pkgs/applications/networking/cluster/kubernetes/kubectl.nix b/pkgs/applications/networking/cluster/kubernetes/kubectl.nix
index ae8db695b9f..048b718eb61 100644
--- a/pkgs/applications/networking/cluster/kubernetes/kubectl.nix
+++ b/pkgs/applications/networking/cluster/kubernetes/kubectl.nix
@@ -13,12 +13,16 @@ stdenv.mkDerivation rec {
     version
     ;
 
-  outputs = [ "out" "man" ];
+  outputs = [ "out" "man" "convert" ];
 
-  WHAT = "cmd/kubectl";
+  WHAT = lib.concatStringsSep " " [
+    "cmd/kubectl"
+    "cmd/kubectl-convert"
+  ];
 
   installPhase = ''
     runHook preInstall
+    install -D _output/local/go/bin/kubectl-convert -t $convert/bin
     install -D _output/local/go/bin/kubectl -t $out/bin
 
     installManPage docs/man/man1/kubectl*
```
