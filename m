From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Thu, 30 Mar 2023 12:26:12 +0000
Message-ID: <222273.c1490214718@nixpkgs.nixlore.dev>
In-Reply-To: <222273@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#issuecomment-1490214718
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were recent commits for `ocaml-torch` that updates to support 2.0.0, this is the diff to fix it in `nixpkgs`:
```diff
diff --git a/pkgs/development/ocaml-modules/torch/default.nix b/pkgs/development/ocaml-modules/torch/default.nix
index acc49fb578d..aa34770ee5c 100644
--- a/pkgs/development/ocaml-modules/torch/default.nix
+++ b/pkgs/development/ocaml-modules/torch/default.nix
@@ -17,7 +17,7 @@
 
 buildDunePackage rec {
   pname = "torch";
-  version = "0.17";
+  version = "20230329"; # Supports libtorch 2.0.0
 
   duneVersion = "3";
   minimalOCamlVersion = "4.08";
@@ -25,7 +25,7 @@ buildDunePackage rec {
   src = fetchFromGitHub {
     owner = "LaurentMazare";
     repo   = "ocaml-${pname}";
-    rev    = version;
+    rev    = "ef7ef30cafecb09e45ec1ed8ce4bedae5947cfa5";
     hash = "sha256-z/9NUBjeFWE63Z/e8OyzDiy8hrn6qzjaiBH8G9MPeos=";
   };
 
@@ -55,6 +55,5 @@ buildDunePackage rec {
     description = "Ocaml bindings to Pytorch";
     maintainers = [ maintainers.bcdarwin ];
     license = licenses.asl20;
-    broken = true; # Needs an update to catch up with pytorch 2.0.0
   };
 }
```
