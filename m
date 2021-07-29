From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c3c: init at unstable-2021-07-30
Date: Thu, 29 Jul 2021 12:00:53 +0000
Message-ID: <131708.rc679085842@nixpkgs.nixlore.dev>
In-Reply-To: <131708.rc678260971@nixpkgs.nixlore.dev>
References: <131708@nixpkgs.nixlore.dev> <131708.rc678260971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131708#discussion_r679085842
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/c3c/default.nix b/pkgs/development/compilers/c3c/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Compiler for the C3 language";
> +    homepage = "https://github.com/c3lang/c3c";
> +    license = licenses.lgpl3Only;
> +    maintainers = with maintainers; [ luc65r ];
> +    platforms = platforms.all;

We dont know if this builds on darwin so lets set platforms to linux only

this can be applied with `git apply file.patch`
```
diff --git a/pkgs/development/compilers/c3c/default.nix b/pkgs/development/compilers/c3c/default.nix
index 2a58fa70808..7d815593a68 100644
--- a/pkgs/development/compilers/c3c/default.nix
+++ b/pkgs/development/compilers/c3c/default.nix
@@ -22,11 +22,30 @@ llvmPackages.stdenv.mkDerivation rec {
     llvmPackages.lld
   ];
 
+  checkInputs = [ python3 ];
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+    
+    pushd ../resources/testproject
+    ../../build/c3c build
+    popd
+
+    pushd ../test
+    rm test_suite/assert/global_static_assert_not_constant.c3
+    python src/tester.py ../build/c3c test_suite/
+    popd
+
+    runHook postCheck
+  '';
+
   meta = with lib; {
     description = "Compiler for the C3 language";
     homepage = "https://github.com/c3lang/c3c";
     license = licenses.lgpl3Only;
     maintainers = with maintainers; [ luc65r ];
-    platforms = platforms.all;
+    platforms = platforms.linux;
   };
 }
```
