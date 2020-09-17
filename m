From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grpcio-tools: add setuptools dependency
Date: Thu, 17 Sep 2020 13:08:57 +0000
Message-ID: <98157.patch.69e313f3bc91@nixpkgs.nixlore.dev>
In-Reply-To: <98157@nixpkgs.nixlore.dev>
References: <98157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98157/commits/69e313f3bc910510b379abbcfee05b106997e8bb
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this change this I get:

```
$ nix-shell -p python3Packages.grpcio-tools --pure

[nix-shell:~/dev/cloudflow/examples/snippets/modules/ROOT/examples/akkastreams-grpc-scala]$ python -m grpc_tools.protoc --include_imports --include_source_info --proto_path=. --descriptor_set_out=api_descriptor.pb --python_out=generated_pb2 --grpc_python_out=generated_pb2 sensordata.proto
Traceback (most recent call last):
  File "/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/runpy.py", line 185, in _run_module_as_main
    mod_name, mod_spec, code = _get_module_details(mod_name, _Error)
  File "/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/runpy.py", line 111, in _get_module_details
    __import__(pkg_name)
  File "/nix/store/s3kqg5qgi8g9kw9s0zzx73ix0bw0g1c8-python3.8-grpcio-tools-1.32.0/lib/python3.8/site-packages/grpc_tools/__init__.py", line 15, in <module>
    from .protoc import main
  File "/nix/store/s3kqg5qgi8g9kw9s0zzx73ix0bw0g1c8-python3.8-grpcio-tools-1.32.0/lib/python3.8/site-packages/grpc_tools/protoc.py", line 17, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
---
 pkgs/development/python-modules/grpcio-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio-tools/default.nix b/pkgs/development/python-modules/grpcio-tools/default.nix
index 94a440bb4f10..c60acb2d1f16 100644
--- a/pkgs/development/python-modules/grpcio-tools/default.nix
+++ b/pkgs/development/python-modules/grpcio-tools/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchPypi, protobuf, grpcio }:
+{ stdenv, buildPythonPackage, fetchPypi, protobuf, grpcio, setuptools }:
 
 buildPythonPackage rec {
   pname = "grpcio-tools";
@@ -11,7 +11,7 @@ buildPythonPackage rec {
 
   enableParallelBuilding = true;
 
-  propagatedBuildInputs = [ protobuf grpcio ];
+  propagatedBuildInputs = [ protobuf grpcio setuptools ];
 
   # no tests in the package
   doCheck = false;
