From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update-python-libraries: make script updateScript friendly
Date: Sun, 11 Oct 2020 19:07:22 +0000
Message-ID: <100268.c706753278@nixpkgs.nixlore.dev>
In-Reply-To: <100268@nixpkgs.nixlore.dev>
References: <100268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100268#issuecomment-706753278
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested this locally:
```
$ nix-shell maintainers/scripts/update.nix --argstr package python3Packages.monty
these derivations will be built:
  /nix/store/0jhzr1r3hzb8gy373c5y56dj5vzjaqvh-packages.json.drv
building '/nix/store/0jhzr1r3hzb8gy373c5y56dj5vzjaqvh-packages.json.drv'...

Going to be running update for following packages:
 - python3.8-monty-3.0.2

Press Enter key to continue...

Running update for:
 - python3.8-monty-3.0.2: UPDATING ...
 - python3.8-monty-3.0.2: DONE.

Packages updated!
$ git diff pkgs/
diff --git a/pkgs/development/python-modules/monty/default.nix b/pkgs/development/python-modules/monty/default.nix
index 77448d0e15f..28713df212c 100644
--- a/pkgs/development/python-modules/monty/default.nix
+++ b/pkgs/development/python-modules/monty/default.nix
@@ -15,7 +15,7 @@

 buildPythonPackage rec {
   pname = "monty";
-  version = "3.0.2";
+  version = "4.0.0";
   disabled = isPy27; # uses type annotations

   # No tests in Pypi
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "materialsvirtuallab";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1wxqxp0j7i6czdpr2r1imgmy3qbgn2l7d4za2h1lg3hllvx6jra1";
+    sha256 = "1zc610kg528wjdm5fr8ncqwi9h8c78020ad60rvjcdk4dpl52p1i";
   };

   checkInputs = [ lsof nose numpy msgpack coverage coveralls pymongo];
```
