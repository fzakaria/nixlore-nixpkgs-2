From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.go,pkgsStatic.go: build fails
Date: Thu, 22 Sep 2022 11:04:05 +0000
Message-ID: <191941.c1254868568@nixpkgs.nixlore.dev>
In-Reply-To: <191941@nixpkgs.nixlore.dev>
References: <191941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191941#issuecomment-1254868568
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had pkgsMusl.go working at one point. One of the things I had to do was skipping some tests that are also skipped in void and alpine packaging.

```diff
+++ b/pkgs/development/compilers/go/1.18.nix
@@ -250,7 +250,7 @@ stdenv.mkDerivation rec {
 
   checkPhase = ''
     runHook preCheck
-    (cd src && HOME=$TMPDIR GOCACHE=$TMPDIR/go-cache ./run.bash --no-rebuild)
+    (cd src && HOME=$TMPDIR GOCACHE=$TMPDIR/go-cache ./run.bash --no-rebuild${lib.optionalString stdenv.hostPlatform.isMusl " --run=='!(^cgo_test$)'"})
     runHook postCheck
   '';
