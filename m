From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: 1.13.8 -> 2.0.4
Date: Sat, 12 Dec 2026 21:37:36 +0000
Message-ID: <594460.rc4900761424@nixpkgs.nixlore.dev>
In-Reply-To: <594460.patch.2605b8659f2c@nixpkgs.nixlore.dev>
References: <594460@nixpkgs.nixlore.dev> <594460.patch.2605b8659f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594460#discussion_r4900761424
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212213736.nERkbrditw9kVriK-Qui5x3g0x0gJznbtpC_2dDGk34@z>

> diff --git a/pkgs/by-name/sh/sherpa-onnx/package.nix b/pkgs/by-name/sh/sherpa-onnx/package.nix
> @@ -30,59 +30,59 @@ let
> [...]
> -        hash = "sha256-kXbMZvx84e34XPNVsG4yDFfbYpffdCd/V1GDRoiTz2E=";
> +        url = "https://github.com/csukuangfj/kaldi-hmm-gmm/archive/refs/tags/v1.4.0.tar.gz";
> +        hash = "sha256-i/Di4T/p8qjSSsbMjsdLq6Ln2X2+ddprJzOwczsC1Zs=";
>        };
>      }
>      {
> -      name = "simple-sentencepiece-0.7.tar.gz";
> +      name = "kaldi_native_io-1.23.2.tar.gz";

New `kaldi_native_io` dependency unconditionally requries python.

```sh
nix build --impure --expr '(import ./. {}).sherpa-onnx.override { pythonSupport = false; }'
```

```text
-- SHERPA_ONNX_ENABLE_PYTHON FALSE
-- KALDI_NATIVE_IO_BUILD_PYTHON: OFF
Could NOT find Python3 (missing: Python3_EXECUTABLE Interpreter)
  build/_deps/kaldi_native_io-src/CMakeLists.txt:151 (find_package)
```

https://github.com/csukuangfj/kaldi_native_io/blob/v1.23.2/CMakeLists.txt#L140-L154

```diff
   nativeBuildInputs = [
     cmake
+    python3Packages.python
-  ]
-  ++ lib.optionals pythonSupport (
-    with python3Packages;
-    [
-      python
-    ]
-  );
+  ];
```
