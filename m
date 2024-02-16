From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Fri, 16 Feb 2024 10:38:34 +0000
Message-ID: <260745.rc1492273300@nixpkgs.nixlore.dev>
In-Reply-To: <260745.rc1489567276@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.rc1489567276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1492273300
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix

I'm struggling to see what could have caused this. The only differences between pre-PR and PR derivations with CUDA disabled are:
- empty `requiredSystemFeatures`
- explicit CMake CUDA bools (set to false)
- `gtest` moved from `nativeBuildInputs` to `buildInputs` (used to be in `nativeCheckInputs` but CUDA build seems to require it even with tests disabled...might make more sense to move it to `nativeBuildInputs`?)

These are the derivations I get for `aarch64-darwin`:
```diff
2c2
<   "/nix/store/4vbimrgd8696g20akj8b4p9kygsj9nqc-onnxruntime-1.16.3.drv": {
---
>   "/nix/store/zcdvp4da0vabck8qzbgnllvv1irmsn37-onnxruntime-1.16.3.drv": {
16c16
<       "buildInputs": "/nix/store/w5yj3imaqc8xhr3640yp2da1l6s3a49d-eigen-3.4.0 /nix/store/i2dcbc3ih19xlyi6fn3gda4jsx4ziv5r-libpng-apng-1.6.40-dev /nix/store/qz1q53jk52ffnpfmwhvqryp5ann0k693-zlib-1.3.1-dev /nix/store/99hvy2hx4981z635x4d8i8l7dy370s7z-nlohmann_json-3.11.3 /nix/store/vbwzachjkxva9vq7384kjzfmcnd6wfxh-microsoft-gsl-4.0.0 /nix/store/348bs6aj6hl1x678a6fpgc07j74c4yp9-python3.11-numpy-1.26.2 /nix/store/bnchchr54mhqsbr1sycdz4lsx9gd6ycs-python3.11-pybind11-2.11.1 /nix/store/gg40g8jckdczcfijl2dlyk795jw5lqqm-python3.11-packaging-23.2 /nix/store/nwpxmkssj81vzc9845c0wfdm1y0qybsp-apple-framework-Foundation-11.0.0 /nix/store/kmv4dg27z9vl8x1ncngrind9dlx4p12l-libiconv-50",
---
>       "buildInputs": "/nix/store/w5yj3imaqc8xhr3640yp2da1l6s3a49d-eigen-3.4.0 /nix/store/i2dcbc3ih19xlyi6fn3gda4jsx4ziv5r-libpng-apng-1.6.40-dev /nix/store/qz1q53jk52ffnpfmwhvqryp5ann0k693-zlib-1.3.1-dev /nix/store/99hvy2hx4981z635x4d8i8l7dy370s7z-nlohmann_json-3.11.3 /nix/store/vbwzachjkxva9vq7384kjzfmcnd6wfxh-microsoft-gsl-4.0.0 /nix/store/kg8zv2yj28r6akb64zjms3ihh4h5r6vz-gtest-1.13.0-dev /nix/store/348bs6aj6hl1x678a6fpgc07j74c4yp9-python3.11-numpy-1.26.2 /nix/store/bnchchr54mhqsbr1sycdz4lsx9gd6ycs-python3.11-pybind11-2.11.1 /nix/store/gg40g8jckdczcfijl2dlyk795jw5lqqm-python3.11-packaging-23.2 /nix/store/nwpxmkssj81vzc9845c0wfdm1y0qybsp-apple-framework-Foundation-11.0.0 /nix/store/kmv4dg27z9vl8x1ncngrind9dlx4p12l-libiconv-50",
19c19
<       "cmakeFlags": "-DABSL_ENABLE_INSTALL=ON -DFETCHCONTENT_FULLY_DISCONNECTED=ON -DFETCHCONTENT_QUIET=OFF -DFETCHCONTENT_SOURCE_DIR_ABSEIL_CPP=/nix/store/h2vcawhf6nchjkw8z2i4dh9pkjn1dbf5-source -DFETCHCONTENT_SOURCE_DIR_DATE=/nix/store/zwbl4j8kfbq8hgw63fd373w08wbig858-source -DFETCHCONTENT_SOURCE_DIR_FLATBUFFERS=/nix/store/m2fqk75fpmil18k78fl40ijjhs6dvdfj-source -DFETCHCONTENT_SOURCE_DIR_GOOGLE_NSYNC=/nix/store/ycv2fcsyjvmscyjgfihp71ycj97cfvhj-source -DFETCHCONTENT_SOURCE_DIR_MP11=/nix/store/isyrk811490mvf66pmzcgrfxk5g7lnl3-source -DFETCHCONTENT_SOURCE_DIR_ONNX=/nix/store/qs5fwxb5fadlx8c8ylpav0zswr9h64iw-source -DFETCHCONTENT_SOURCE_DIR_PYTORCH_CPUINFO=/nix/store/6yb2nyg9rr4x0cyz8xin2774cpdm7ksd-source -DFETCHCONTENT_SOURCE_DIR_RE2=/nix/store/mv89wv7daf7fflbcl8acj6rk3gszhian-source -DFETCHCONTENT_SOURCE_DIR_SAFEINT=/nix/store/apga4nb1hib7i9w0jsg67rd1px640sqa-source -DFETCHCONTENT_TRY_FIND_PACKAGE_MODE=ALWAYS -Donnxruntime_BUILD_SHARED_LIB=ON -Donnxruntime_BUILD_UNIT_TESTS=ON -Donnxruntime_ENABLE_LTO=ON -Donnxruntime_USE_FULL_PROTOBUF=OFF -Donnxruntime_ENABLE_PYTHON=ON",
---
>       "cmakeFlags": "-DABSL_ENABLE_INSTALL=ON -DFETCHCONTENT_FULLY_DISCONNECTED=ON -DFETCHCONTENT_QUIET=OFF -DFETCHCONTENT_SOURCE_DIR_ABSEIL_CPP=/nix/store/h2vcawhf6nchjkw8z2i4dh9pkjn1dbf5-source -DFETCHCONTENT_SOURCE_DIR_DATE=/nix/store/zwbl4j8kfbq8hgw63fd373w08wbig858-source -DFETCHCONTENT_SOURCE_DIR_FLATBUFFERS=/nix/store/m2fqk75fpmil18k78fl40ijjhs6dvdfj-source -DFETCHCONTENT_SOURCE_DIR_GOOGLE_NSYNC=/nix/store/ycv2fcsyjvmscyjgfihp71ycj97cfvhj-source -DFETCHCONTENT_SOURCE_DIR_MP11=/nix/store/isyrk811490mvf66pmzcgrfxk5g7lnl3-source -DFETCHCONTENT_SOURCE_DIR_ONNX=/nix/store/qs5fwxb5fadlx8c8ylpav0zswr9h64iw-source -DFETCHCONTENT_SOURCE_DIR_PYTORCH_CPUINFO=/nix/store/6yb2nyg9rr4x0cyz8xin2774cpdm7ksd-source -DFETCHCONTENT_SOURCE_DIR_RE2=/nix/store/mv89wv7daf7fflbcl8acj6rk3gszhian-source -DFETCHCONTENT_SOURCE_DIR_SAFEINT=/nix/store/apga4nb1hib7i9w0jsg67rd1px640sqa-source -DFETCHCONTENT_TRY_FIND_PACKAGE_MODE=ALWAYS -Donnxruntime_BUILD_SHARED_LIB=ON -Donnxruntime_BUILD_UNIT_TESTS=ON -Donnxruntime_ENABLE_LTO=ON -Donnxruntime_USE_FULL_PROTOBUF=OFF -Donnxruntime_USE_CUDA:BOOL=FALSE -Donnxruntime_USE_NCCL:BOOL=FALSE -Donnxruntime_ENABLE_PYTHON=ON",
29,30c29,30
<       "dev": "/nix/store/divc2skzrpw9cgx0dmpl23v1h5qhmg0j-onnxruntime-1.16.3-dev",
<       "dist": "/nix/store/abi98rg1r7zhzv4iy274f9ckmw32dz5k-onnxruntime-1.16.3-dist",
---
>       "dev": "/nix/store/xi448bn3349hgc71bx357r92hvx1ng9a-onnxruntime-1.16.3-dev",
>       "dist": "/nix/store/l2jfgdw4ad51rx789fg0zhjl65yisws6-onnxruntime-1.16.3-dist",
38,39c38,39
<       "nativeBuildInputs": "/nix/store/0ji4vn8skxs7kshk9h44p1y5qrh2gswm-cmake-3.27.9 /nix/store/0f8369ffv9dfkd93ghgiy1khs9yw57js-pkg-config-wrapper-0.29.2 /nix/store/flkpbg20pfzfa9f2lwzrzjl718i2ccw7-python3-3.11.7 /nix/store/k7hf8mffikdpn9gspkxlh4dhp511phhl-protobuf-21.12 /nix/store/k6snj78rgh2x8vwifg7dgr1fjcgpsfdx-python3.11-pip-23.3.1 /nix/store/flkpbg20pfzfa9f2lwzrzjl718i2ccw7-python3-3.11.7 /nix/store/jjnw6pihd8z32p96ssl2zdjjwry8czkr-python-output-dist-hook /nix/store/pvg9xa4qhd977k4zax0z8x4hgxvcihpw-python3.11-setuptools-69.0.3 /nix/store/yqhsc184n1jzv2v7w9zalxp71dhvb7xm-python3.11-wheel-0.42.0 /nix/store/kg8zv2yj28r6akb64zjms3ihh4h5r6vz-gtest-1.13.0-dev /nix/store/14a99rbrb350d4zp49ds09isyssm5ksm-python3.11-pytest-7.4.4 /nix/store/b7sal030gcdv8manwyf26ii17n0gcqgn-python3.11-sympy-1.12 /nix/store/qs5fwxb5fadlx8c8ylpav0zswr9h64iw-source",
<       "out": "/nix/store/xcbp1pdh8i3xziwrzxha2zl4ckh81ld5-onnxruntime-1.16.3",
---
>       "nativeBuildInputs": "/nix/store/0ji4vn8skxs7kshk9h44p1y5qrh2gswm-cmake-3.27.9 /nix/store/0f8369ffv9dfkd93ghgiy1khs9yw57js-pkg-config-wrapper-0.29.2 /nix/store/flkpbg20pfzfa9f2lwzrzjl718i2ccw7-python3-3.11.7 /nix/store/k7hf8mffikdpn9gspkxlh4dhp511phhl-protobuf-21.12 /nix/store/k6snj78rgh2x8vwifg7dgr1fjcgpsfdx-python3.11-pip-23.3.1 /nix/store/flkpbg20pfzfa9f2lwzrzjl718i2ccw7-python3-3.11.7 /nix/store/jjnw6pihd8z32p96ssl2zdjjwry8czkr-python-output-dist-hook /nix/store/pvg9xa4qhd977k4zax0z8x4hgxvcihpw-python3.11-setuptools-69.0.3 /nix/store/yqhsc184n1jzv2v7w9zalxp71dhvb7xm-python3.11-wheel-0.42.0 /nix/store/14a99rbrb350d4zp49ds09isyssm5ksm-python3.11-pytest-7.4.4 /nix/store/b7sal030gcdv8manwyf26ii17n0gcqgn-python3.11-sympy-1.12 /nix/store/qs5fwxb5fadlx8c8ylpav0zswr9h64iw-source",
>       "out": "/nix/store/miqknr3pblylgvrfj1chmw0bq3w46pqf-onnxruntime-1.16.3",
47a48
>       "requiredSystemFeatures": "",
261c262
<         "path": "/nix/store/divc2skzrpw9cgx0dmpl23v1h5qhmg0j-onnxruntime-1.16.3-dev"
---
>         "path": "/nix/store/xi448bn3349hgc71bx357r92hvx1ng9a-onnxruntime-1.16.3-dev"
264c265
<         "path": "/nix/store/abi98rg1r7zhzv4iy274f9ckmw32dz5k-onnxruntime-1.16.3-dist"
---
>         "path": "/nix/store/l2jfgdw4ad51rx789fg0zhjl65yisws6-onnxruntime-1.16.3-dist"
267c268
<         "path": "/nix/store/xcbp1pdh8i3xziwrzxha2zl4ckh81ld5-onnxruntime-1.16.3"
---
>         "path": "/nix/store/miqknr3pblylgvrfj1chmw0bq3w46pqf-onnxruntime-1.16.3"
```
