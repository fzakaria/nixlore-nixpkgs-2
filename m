From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dask-yarn: init at 0.9
Date: Tue, 29 Mar 2022 16:11:32 +0000
Message-ID: <165226.rc837661647@nixpkgs.nixlore.dev>
In-Reply-To: <165226.rc835773809@nixpkgs.nixlore.dev>
References: <165226@nixpkgs.nixlore.dev> <165226.rc835773809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165226#discussion_r837661647
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skein/default.nix b/pkgs/development/python-modules/skein/default.nix
> @@ -2,39 +2,51 @@
> [...]
> +  jarHash = "sha256-UGiEoTZ17IhLG72FZ18Zb+Ej4T8z9rMIMDUxzSZGZyY=";
> +  skeinJar = callPackage ./skeinjar.nix { inherit pname version jarHash; };
> +
>    disabled = isPy27;
>  
> -  propagatedBuildInputs = with pythonPackages; [ cryptography grpcio grpcio-tools jupyter pytest pyyaml requests jre ];
> +  propagatedBuildInputs = [ cryptography grpcio pyyaml ];
> +  buildInputs = [ pytest jupyter grpcio-tools ];

I remember now, this is how I tried to do it first. If pytest is run in checkPhase, it will get stuck.

diff:

```diff
diff --git a/pkgs/development/python-modules/skein/default.nix b/pkgs/development/python-modules/skein/default.nix
index 59b47dba120..b0378c7a6d7 100644
--- a/pkgs/development/python-modules/skein/default.nix
+++ b/pkgs/development/python-modules/skein/default.nix
@@ -10,6 +10,7 @@
 , pytest
 , grpcio-tools
 , hadoop
+, pytestCheckHook
 }:

 buildPythonPackage rec {
@@ -26,7 +27,7 @@ buildPythonPackage rec {
   disabled = isPy27;

   propagatedBuildInputs = [ cryptography grpcio pyyaml ];
-  buildInputs = [ pytest jupyter grpcio-tools ];
+  buildInputs = [ jupyter grpcio-tools ];

   preBuild = ''
     # Ensure skein.jar exists skips the maven build in setup.py
@@ -39,6 +40,8 @@ buildPythonPackage rec {
       --replace "else 'java'" "else '${hadoop.jdk}/bin/java'"
   '';

+  checkInputs = [ pytestCheckHook ];
+
   pythonImportsCheck = [ "skein" ];

   meta = with lib; {
```

build log:
```
.
.
.
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/skein-0.8.1/dist /build/skein-0.8.1
Processing ./skein-0.8.1-py3-none-any.whl
Requirement already satisfied: cryptography in /nix/store/1ak7jkgjyyqxwy13cm2qzfvdyy8d47nc-python3.9-cryptography-36.0.0/lib/python3.9/site-packages (from skein==0.8.1) (36.0.0)
Requirement already satisfied: pyyaml in /nix/store/va4j4930kj0svadrq01pvv83k3rvbl59-python3.9-pyyaml-6.0/lib/python3.9/site-packages (from skein==0.8.1) (6.0)
Requirement already satisfied: protobuf>=3.5.0 in /nix/store/w51jrjasqy1dh71bvwcd4jdaf7yy63wk-python3.9-protobuf-3.19.3/lib/python3.9/site-packages (from skein==0.8.1) (3.19.3)
Requirement already satisfied: grpcio>=1.11.0 in /nix/store/682808rzfh3lkvhl48ppm9kx2z7hy00c-python3.9-grpcio-1.43.0/lib/python3.9/site-packages (from skein==0.8.1) (1.43.0)
Requirement already satisfied: six>=1.5.2 in /nix/store/5cqp0x613vxqlad25w18fmzcyi0p7lzv-python3.9-six-1.16.0/lib/python3.9/site-packages (from grpcio>=1.11.0->skein==0.8.1) (1.16.0)
Requirement already satisfied: cffi>=1.12 in /nix/store/8nhm05fvzscamaqmcpqfkqna6lwdb4m1-python3.9-cffi-1.15.0/lib/python3.9/site-packages (from cryptography->skein==0.8.1) (1.15.0)
Requirement already satisfied: pycparser in /nix/store/ykg29kij732bj9vic5vsw993s9wq1686-python3.9-pycparser-2.21/lib/python3.9/site-packages (from cffi>=1.12->cryptography->skein==0.8.1) (2.21)
Installing collected packages: skein
Successfully installed skein-0.8.1
/build/skein-0.8.1
Finished executing pipInstallPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ihls0xl5xzaq9p0w45dy5pxbw88ch3zw-python3.9-skein-0.8.1
strip is /nix/store/jz10kjr0lnhynwxnrzv4kcwbjs5s0ri8-gcc-wrapper-10.3.0/bin/strip
stripping (with command strip and flags -S) in /nix/store/ihls0xl5xzaq9p0w45dy5pxbw88ch3zw-python3.9-skein-0.8.1/lib  /nix/store/ihls0xl5xzaq9p0w45dy5pxbw88ch3zw-python3.9-skein-0.8.1/bin
patching script interpreter paths in /nix/store/ihls0xl5xzaq9p0w45dy5pxbw88ch3zw-python3.9-skein-0.8.1
checking for references to /build/ in /nix/store/ihls0xl5xzaq9p0w45dy5pxbw88ch3zw-python3.9-skein-0.8.1...
Rewriting #!/nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10/bin/python3.9 to #!/nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10
wrapping `/nix/store/ihls0xl5xzaq9p0w45dy5pxbw88ch3zw-python3.9-skein-0.8.1/bin/skein'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
running install tests
no Makefile or custom installCheckPhase, doing nothing
pythonCatchConflictsPhase
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: skein
pytestCheckPhase
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.9.10, pytest-6.2.5, py-1.11.0, pluggy-1.0.0
rootdir: /build/skein-0.8.1
collected 213 items
```
It just stays there


nix-top:
```
:: (nixbld1) → /tmp/nix-build-python3.9-skein-0.8.1.drv-0
  UID     PID    PPID STIME     TIME COMMAND
30001 3621785 3619506 21:15 00:00:00 bash -e /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh
30001 3622133 3621785 21:15 00:00:01 /nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10/bin/python3.9 -m pytest
30001 3622448 3622133 21:15 00:00:04 /nix/store/fq64f8garc0h9936v63xvsjahr79j9hc-openjdk-headless-11.0.12+7/bin/java -Dskein.log.level=INFO com.anaconda.skein.Driver --jar /build/skein-0.8.1/skein/java/skein.jar
```
