From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocfft: init at 1.0.18-5.3.1
Date: Fri, 28 Oct 2022 07:08:30 +0000
Message-ID: <197693.c1294554844@nixpkgs.nixlore.dev>
In-Reply-To: <197693@nixpkgs.nixlore.dev>
References: <197693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197693#issuecomment-1294554844
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After running all tests and making a manual cmake build without nix, I cannot find any files or anything missing.
The failed tests such as ``unknown file: Failure
C++ exception with description "rocfft_plan_create failed" thrown in the test body.
[  FAILED  ] pow2_1D/accuracy_test.vs_fftw/complex_forward_len_2048_double_ip_batch_2_istride_1_CI_ostride_1_CI_idist_0_odist_0_ioffset_0_0_ooffset_0_0, where GetParam() = length: 2048, istride: 1, idist: 0, ostride: 1, odist: 0, batch: 2, isize:, osize:, ioffset: 0 0, ooffset: 0 0, in-place, transform_type: fft_transform_type_complex_forward, fft_array_type_complex_interleaved -> fft_array_type_complex_interleaved, double-precision, ilength: 2048, olength: 2048, ibuffer_size:, obuffer_size:,  (15 ms)`` seem to be on upstream's end.

```console
14158 FAILED TESTS
  YOU HAVE 304128 DISABLED TESTS

single precision max l-inf epsilon: 1.84179e+14
single precision max l2 epsilon:     2.40348e+16
double precision max l-inf epsilon: 1.81827e-16
double precision max l2 epsilon:     1.00409e-14

~/Downloads via ❄️  impure (shell) took 45m12s 
❯ /nix/store/dz4yjfbdlxkc9447lhd877dfx890k7i9-rocfft-1.0.18-5.3.0-test/bin/rocfft-test
single epsilon: 3.75e-05	double epsilon: 1e-15
rocFFT version: 1.0.18.
[==========] Running 284040 tests from 35 test suites.
[----------] Global test environment set-up.
```
