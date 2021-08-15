From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: better warning and error messages
Date: Sun, 15 Aug 2021 18:11:48 +0000
Message-ID: <134215.c899090612@nixpkgs.nixlore.dev>
In-Reply-To: <134215@nixpkgs.nixlore.dev>
References: <134215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134215#issuecomment-899090612
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  not the scope of this PR

I wrote a test for you, and it's failing:
```diff
diff --git a/pkgs/build-support/buildenv/test.nix b/pkgs/build-support/buildenv/test.nix
new file mode 100644
index 00000000000..ea445fe7278
--- /dev/null
+++ b/pkgs/build-support/buildenv/test.nix
@@ -0,0 +1,18 @@
+{ buildEnv, runCommand }: let
+  danglingSymlink = runCommand "danglingSymlink" {} ''
+    mkdir $out
+    ln -s /does/not/exist $out/bin
+  '';
+  collidingDir = runCommand "collidingDir" {} ''
+    mkdir -p $out/bin
+    echo foo > $out/bin/foo
+  '';
+  result = buildEnv {
+    name = "regression-for-issue-82685";
+    paths = [ danglingSymlink collidingDir ];
+  };
+in
+  runCommand "check" {} ''
+    [ "$(cat ${result}/bin/foo)" = foo ]
+  ''
+
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index ebf732839ce..5189ff8e1fb 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -55,4 +55,6 @@ with pkgs;
   trivial-overriding = callPackage ../build-support/trivial-builders/test-overriding.nix {};
 
   writers = callPackage ../build-support/writers/test.nix {};
+
+  buildEnv = callPackage ../build-support/buildenv/test.nix {};
 }
```
Ouput:
```
$  nix-build . -A tests.buildEnv 
these derivations will be built:
  /nix/store/0nx0c906m3rbnmz751n30v470s6kxxss-builder.pl.drv
  /nix/store/2wvhvqsyc2vws0nibyb7yb6iaign7w8m-danglingSymlink.drv
  /nix/store/fb9mivym0fbr83ysncfylm8y3mbwadp9-collidingDir.drv
  /nix/store/43m12l9fz6mvdpfwg7gn3xc62r8ndffp-regression-for-issue-82685.drv
  /nix/store/ylkdjx2yi7hrd85lzmngj4nzrbb84i61-check.drv
building '/nix/store/0nx0c906m3rbnmz751n30v470s6kxxss-builder.pl.drv'...
building '/nix/store/fb9mivym0fbr83ysncfylm8y3mbwadp9-collidingDir.drv'...
building '/nix/store/2wvhvqsyc2vws0nibyb7yb6iaign7w8m-danglingSymlink.drv'...
building '/nix/store/43m12l9fz6mvdpfwg7gn3xc62r8ndffp-regression-for-issue-82685.drv'...
Use of uninitialized value in string eq at /nix/store/4j9jcksbmi1gxyxz98w7gziwvgj3fjdl-builder.pl line 133.
Use of uninitialized value $stat1 in numeric ne (!=) at /nix/store/4j9jcksbmi1gxyxz98w7gziwvgj3fjdl-builder.pl line 94.
Use of uninitialized value $stat1 in bitwise and (&) at /nix/store/4j9jcksbmi1gxyxz98w7gziwvgj3fjdl-builder.pl line 95.
different permissions in `/nix/store/v1ynhg68mnq7ki775ayzcjr4ww9fv461-danglingSymlink/bin' and `/nix/store/785a8sscyv7i42mhrp6yidkin86nvg12-collidingDir/bin': 0000 <-> 0555 at /nix/store/4j9jcksbmi1gxyxz98w7gziwvgj3fjdl-builder.pl line 95.
collision between `/nix/store/785a8sscyv7i42mhrp6yidkin86nvg12-collidingDir/bin' and `/nix/store/v1ynhg68mnq7ki775ayzcjr4ww9fv461-danglingSymlink/bin'
builder for '/nix/store/43m12l9fz6mvdpfwg7gn3xc62r8ndffp-regression-for-issue-82685.drv' failed with exit code 2
cannot build derivation '/nix/store/ylkdjx2yi7hrd85lzmngj4nzrbb84i61-check.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ylkdjx2yi7hrd85lzmngj4nzrbb84i61-check.drv' failed
```
It really looks like https://github.com/NixOS/nixpkgs/issues/82685 so I suspect something is off.
