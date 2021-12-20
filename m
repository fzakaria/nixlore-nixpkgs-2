From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngn-k: unstable-2021-08-30 -> unstable-2021-12-17
Date: Mon, 20 Dec 2021 17:52:58 +0000
Message-ID: <151118.rc772562749@nixpkgs.nixlore.dev>
In-Reply-To: <151118.rc771845113@nixpkgs.nixlore.dev>
References: <151118@nixpkgs.nixlore.dev> <151118.rc771845113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151118#discussion_r772562749
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ngn-k/default.nix b/pkgs/development/interpreters/ngn-k/default.nix
> @@ -31,21 +31,25 @@ useStdenv.mkDerivation {
> [...]
>    inherit doCheck;
>  
>    installPhase = ''
>      runHook preInstall
>      install -Dm755 k "$out/bin/k"
>      install -Dm755 repl.k "$out/bin/k-repl"
> +    install -Dm755 libk.so "$out/lib/libk.so"
> +    install -Dm644 k.h "$out/include/k.h"

This patch should do the trick:

```diff
diff --git a/pkgs/development/interpreters/ngn-k/default.nix b/pkgs/development/interpreters/ngn-k/default.nix
index 19d50f41370..f4d78a10c5f 100644
--- a/pkgs/development/interpreters/ngn-k/default.nix
+++ b/pkgs/development/interpreters/ngn-k/default.nix
@@ -44,12 +44,14 @@ useStdenv.mkDerivation {
   checkTarget = "t";
   inherit doCheck;
 
+  outputs = [ "out" "dev" "lib" ];
+
   installPhase = ''
     runHook preInstall
     install -Dm755 k "$out/bin/k"
     install -Dm755 repl.k "$out/bin/k-repl"
-    install -Dm755 libk.so "$out/lib/libk.so"
-    install -Dm644 k.h "$out/include/k.h"
+    install -Dm755 libk.so "$lib/lib/libk.so"
+    install -Dm644 k.h "$dev/include/k.h"
     install -Dm644 LICENSE -t "$out/share/ngn-k"
     substituteInPlace "$out/bin/k-repl" --replace "#!k" "#!$out/bin/k"
     runHook postInstall
```
