From: "haraldh" <haraldh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix: update sgx packages
Date: Thu, 25 Jan 2024 13:43:58 +0000
Message-ID: <243098.c1910248447@nixpkgs.nixlore.dev>
In-Reply-To: <243098@nixpkgs.nixlore.dev>
References: <243098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243098#issuecomment-1910248447
X-GitHub-Login: haraldh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm.. the sgx-ssl tests may use ASM ops, which are not available in the build environment, but on any SGX capable CPU..

In
https://logs.ofborg.org/?attempt_id=9985ec19-8124-40a4-8162-2979e89c4839&key=nixos%2Fnixpkgs.243098
it fails with `Illegal instruction`

On my machine:

```
INFO: Enclave configuration 'MiscSelect' and 'MiscSelectMask' will prevent enclave from using dynamic features. To use the dynamic features on SGX2 platfo>
The required memory is 25116672B.
The required memory is 0x17f4000, 24528 KB.
handle_compatible_metadata: Overwrite with metadata version 0x100000004
Succeed.
SIGN =>  TestEnclave.signed.so
make[3]: Leaving directory '/build/source/Linux/sgx/test_app'
make -f sgx_u.mk test
make[3]: Entering directory '/build/source/Linux/sgx/test_app'
token_path: /build/enclave.token
Start tests
{"public":"3082020a0282020100aa412a0365a79908265cdba52ad5e61db77dd7ad823828f27f4950e3685788cb328928f3909e53ff4b3eac66408dce1b0f96dfade21ceac02a93b1217e2dd>
{"private":"308209270201000282020100aa412a0365a79908265cdba52ad5e61db77dd7ad823828f27f4950e3685788cb328928f3909e53ff4b3eac66408dce1b0f96dfade21ceac02a93b1>
test rsa_key_gen completed
{"public":"045da1d897b35fbdf5e1a736788a742f9e800669c0aaf11285be5a2d040859bb9dc82d88db35b46899b2ca0d3c63f34a53f47eb9cc7701e5fef1095c87610f9f61745c33c0b4b84>
{"private":"3081a40201010430d98c24b2e29c53a4fd9395126ec69870063a7b4f9e17a3143b3f0c61f66cf6c7733c650b1ba4017e7349d03fa047eccba00706052b81040022a16403620004>
test ec_key_gen completed
test rsa_test completed
     y^2 = x^3 + a*x + b (mod p)
A cyclic subgroup:
     point at infinity
combined multiplication ...
 ok
[...]
RUN  =>  TestApp [SIM|x64, OK]
make[3]: Leaving directory '/build/source/Linux/sgx/test_app'
make[2]: Leaving directory '/build/source/Linux/sgx/test_app'
make[1]: Leaving directory '/build/source/Linux/sgx'
make: Leaving directory '/build/source/Linux'
```
