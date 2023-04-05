From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk: certain components are built (by Google) with CGO enabled and must be patchElf'd
Date: Wed, 05 Apr 2023 15:06:04 +0000
Message-ID: <211689.c1497648234@nixpkgs.nixlore.dev>
In-Reply-To: <211689@nixpkgs.nixlore.dev>
References: <211689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211689#issuecomment-1497648234
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now when I build 
```
(google-cloud-sdk.withExtraComponents ([
  google-cloud-sdk.components.gke-gcloud-auth-plugin
  google-cloud-sdk.components.kubectl
]))
```
I get this all the time:
```
searching for dependencies of /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/lib/libpython3.9.so
    libcrypt.so.1 -> not found!
searching for dependencies of /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/lib/libpython3.so
    $ORIGIN/../lib/libpython3.9.so.1.0 -> found: /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/lib
setting RPATH to: /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/lib
searching for dependencies of /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/lib/libpython3.9.so.1.0
    libcrypt.so.1 -> not found!
searching for dependencies of /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/lib/python3.9/lib-dynload/_testcapi.cpython-39-x86_64-linux-gnu.so
searching for dependencies of /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/lib/python3.9/lib-dynload/xxlimited.cpython-39-x86_64-linux-gnu.so
skipping /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/lib/python3.9/config-3.9-x86_64-linux-gnu/python.o because it contains no segment
searching for dependencies of /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/lib/python3.9/site-packages/_cffi_backend.cpython-39-x86_64-linux-gnu.so
    libffi-c643fa1a.so.6.0.4 -> found: /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/lib/python3.9/site-packages/cffi.libs
setting RPATH to: /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/lib/python3.9/site-packages/cffi.libs
searching for dependencies of /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/lib/python3.9/site-packages/cryptography/hazmat/bindings/_openssl.abi3.so
searching for dependencies of /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/lib/python3.9/site-packages/cryptography/hazmat/bindings/_rust.abi3.so
searching for dependencies of /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/lib/python3.9/site-packages/google_crc32c.libs/libcrc32c-7ebc40c5.so.1.1.0
    libstdc++.so.6 -> found: /nix/store/shasq3azl2298vqkvq5mc7vivdqp3yrj-gcc-12.2.0-lib/lib
setting RPATH to: /nix/store/shasq3azl2298vqkvq5mc7vivdqp3yrj-gcc-12.2.0-lib/lib
searching for dependencies of /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/lib/python3.9/site-packages/grpc/_cython/cygrpc.cpython-39-x86_64-linux-gnu.so
    libstdc++.so.6 -> found: /nix/store/shasq3azl2298vqkvq5mc7vivdqp3yrj-gcc-12.2.0-lib/lib
setting RPATH to: /nix/store/shasq3azl2298vqkvq5mc7vivdqp3yrj-gcc-12.2.0-lib/lib
searching for dependencies of /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/lib/python3.9/site-packages/cffi.libs/libffi-c643fa1a.so.6.0.4
searching for dependencies of /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/lib/python3.9/site-packages/google_crc32c/_crc32c.cpython-39-x86_64-linux-gnu.so
    libcrc32c-7ebc40c5.so.1.1.0 -> found: /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/lib/python3.9/site-packages/google_crc32c.libs
setting RPATH to: /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/lib/python3.9/site-packages/google_crc32c.libs
searching for dependencies of /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/lib/python3.9/site-packages/crcmod/_crcfunext.cpython-39-x86_64-linux-gnu.so
setting interpreter of /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/bin/python3.9
searching for dependencies of /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/bin/python3.9
    $ORIGIN/../lib/libpython3.9.so.1.0 -> found: /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/lib
    libcrypt.so.1 -> not found!
setting RPATH to: /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/lib
setting interpreter of /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/bin/python3
searching for dependencies of /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/bin/python3
    $ORIGIN/../lib/libpython3.9.so.1.0 -> found: /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/lib
    libcrypt.so.1 -> not found!
setting RPATH to: /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/lib
auto-patchelf: 4 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libcrypt.so.1 wanted by /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/lib/libpython3.9.so
error: auto-patchelf could not satisfy dependency libcrypt.so.1 wanted by /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/lib/libpython3.9.so.1.0
error: auto-patchelf could not satisfy dependency libcrypt.so.1 wanted by /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/bin/python3.9
error: auto-patchelf could not satisfy dependency libcrypt.so.1 wanted by /nix/store/2rcxi6aj9p44dn3qsn3962821vb6r8iz-bundled-python3-unix-linux-x86_64-3.9.16/google-cloud-sdk/platform/bundledpythonunix/bin/python3
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
/nix/store/sw36plhp82916wwg6i6097rkzza7d950-stdenv-linux/setup: line 79: pop_var_context: head of shell_variables not a function context
/nix/store/sw36plhp82916wwg6i6097rkzza7d950-stdenv-linux/setup: line 1457: pop_var_context: head of shell_variables not a function context
/nix/store/sw36plhp82916wwg6i6097rkzza7d950-stdenv-linux/setup: line 1594: pop_var_context: head of shell_variables not a function context
```
