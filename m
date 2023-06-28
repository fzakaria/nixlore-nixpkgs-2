From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3Packages.execnet: disable tests as they randomly crash, cleanup
Date: Wed, 28 Jun 2023 15:33:28 +0000
Message-ID: <240131.rc1245412178@nixpkgs.nixlore.dev>
In-Reply-To: <240131.patch.40961a8ff5ce@nixpkgs.nixlore.dev>
References: <240131@nixpkgs.nixlore.dev> <240131.patch.40961a8ff5ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240131#discussion_r1245412178
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/execnet/default.nix b/pkgs/development/python-modules/execnet/default.nix
> @@ -44,8 +44,10 @@ buildPythonPackage rec {
>      apipkg
>    ];
>  
> +  # sometimes crashes with: OSError: [Errno 9] Bad file descriptor
> +  doCheck = !isPyPy;
> +
>    nativeCheckInputs = [
> -    py

This is still required as `python310Packages.execnet` now fails to build with the following errors:

```                                                                                                   
FAILED testing/test_basics.py::TestSerializeAPI::test_bytesio[123] - AttributeError: module 'py' has no attribute 'io'                                                                                            
FAILED testing/test_basics.py::TestSerializeAPI::test_bytesio[42] - AttributeError: module 'py' has no attribute 'io'                                                                                             
FAILED testing/test_basics.py::TestSerializeAPI::test_bytesio[val2] - AttributeError: module 'py' has no attribute 'io'                                                                                           
FAILED testing/test_basics.py::TestSerializeAPI::test_bytesio[val3] - AttributeError: module 'py' has no attribute 'io'                                                                                           
FAILED testing/test_basics.py::test_subprocess_interaction[sys.executable] - AttributeError: module 'py' has no attribute 'code'                                                                                  
FAILED testing/test_basics.py::test_io_message[thread-sys.executable] - AttributeError: module 'py' has no attribute 'code'                                                                                       
FAILED testing/test_basics.py::test_popen_io[thread-sys.executable] - AttributeError: module 'py' has no attribute 'code'                                                                                         
FAILED testing/test_basics.py::test_stdouterrin_setnull[thread] - AttributeError: module 'py' has no attribute 'io'                                                                                               
FAILED testing/test_basics.py::test_exectask[thread] - AttributeError: module 'py' has no attribute 'io'                                                                                                          
FAILED testing/test_threadpool.py::test_pool_clean_shutdown[thread] - AttributeError: module 'py' has no attribute 'io'                                                                                           
FAILED testing/test_basics.py::test_rinfo_source[sys.executable] - AttributeError: module 'py' has no attribute 'code'                                                                                            
FAILED testing/test_basics.py::test_geterrortext[sys.executable] - AttributeError: module 'py' has no attribute 'code'                                                                                            
FAILED testing/test_basics.py::TestMessage::test_wire_protocol - AttributeError: module 'py' has no attribute 'io'                                                                                                
FAILED testing/test_basics.py::TestSourceOfFunction::test_function_without_known_source_fails - AttributeError: module 'py' has no attribute 'builtin'
FAILED testing/test_basics.py::TestGlobalFinder::test_local - AttributeError: module 'py' has no attribute 'code'
FAILED testing/test_basics.py::TestGlobalFinder::test_global - AttributeError: module 'py' has no attribute 'code'
FAILED testing/test_basics.py::TestGlobalFinder::test_builtin - AttributeError: module 'py' has no attribute 'code'
FAILED testing/test_basics.py::TestGlobalFinder::test_method_call - AttributeError: module 'py' has no attribute 'code'
```
