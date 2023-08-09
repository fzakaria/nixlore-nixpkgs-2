From: "icyrockcom" <icyrockcom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.polars: 0.17.11 -> 0.18.0 + unmark broken on aarch64-linux
Date: Wed, 09 Aug 2023 22:38:25 +0000
Message-ID: <237495.c1672271845@nixpkgs.nixlore.dev>
In-Reply-To: <237495@nixpkgs.nixlore.dev>
References: <237495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237495#issuecomment-1672271845
X-GitHub-Login: icyrockcom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@supermarin I can confirm compilation fails for me as well, with a couple of similar errors:
```
error[E0277]: the trait bound `T: SimdCast` is not satisfied
  --> /build/source/polars/polars-arrow/src/kernels/agg_mean.rs:25:26
   |
25 |         reduced += chunk.cast::<f64>();
   |                          ^^^^ the trait `SimdCast` is not implemented for `T`
   |
note: required by a bound in `std::simd::Simd::<T, N>::cast`
  --> /build/rustc-1.71.1-src/library/core/src/../../portable-simd/crates/core_simd/src/vector.rs:325:5
help: consider further restricting this bound
   |
17 |     T: NativeType + SimdElement + ToPrimitive + std::simd::SimdCast,
   |                                               +++++++++++++++++++++

error[E0277]: the trait bound `T: SimdCast` is not satisfied
  --> /build/source/polars/polars-arrow/src/kernels/agg_mean.rs:57:43
   |
57 |             let chunk = Simd::from(chunk).cast::<f64>();
   |                                           ^^^^ the trait `SimdCast` is not implemented for `T`
   |
note: required by a bound in `std::simd::Simd::<T, N>::cast`
  --> /build/rustc-1.71.1-src/library/core/src/../../portable-simd/crates/core_simd/src/vector.rs:325:5
help: consider further restricting this bound
   |
44 |     T: NativeType + SimdElement + ToPrimitive + IsFloat + std::simd::SimdCast,
   |                                                         +++++++++++++++++++++

For more information about this error, try `rustc --explain E0277`.
error: could not compile `polars-arrow` (lib) due to 2 previous errors
```
However, this is not due to polars itself not working on x64 - I use it daily on x64. :)

It might be due to recent upgrade to rust 1.71.1 (it was 1.70.0 when @kirillrdy built it I think). The cached version should definitely work though.

So I guess you may want to temporarily downgrade your nixpkgs to a working version or you can try using my PR to get you 0.18.13. Or wait a couple of weeks, hopefully by then it will get approved and built by hydra. :)
