From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: 1.13.8 -> 2.0.4
Date: Sat, 12 Dec 2026 21:40:51 +0000
Message-ID: <594460.rc4900773699@nixpkgs.nixlore.dev>
In-Reply-To: <594460.patch.2605b8659f2c@nixpkgs.nixlore.dev>
References: <594460@nixpkgs.nixlore.dev> <594460.patch.2605b8659f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594460#discussion_r4900773699
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212214051.P9k0y-dM1uxcXuJk6JnCVTPWHKKL4aFNv2Y6V47TTjQ@z>

> diff --git a/pkgs/by-name/sh/sherpa-onnx/package.nix b/pkgs/by-name/sh/sherpa-onnx/package.nix
> @@ -30,59 +30,59 @@ let
> [...]
> -        hash = "sha256-3bolvTXpxsdbxwbBJgAbjOjghNQO83BQ5qppY+g264s=";
> +        url = "https://github.com/k2-fsa/kaldi-decoder/archive/refs/tags/v0.6.5.tar.gz";
> +        hash = "sha256-Bf9LA1Drbhj2cNDHiQOzxdq0NuQyHf/ZDvFPJuptfIU=";
>        };
>      }
>      {
> -      name = "piper-phonemize-f3ff95afc03640bc1399e113e83361192a2fafb4.zip";
> +      name = "utf8proc-2.12.0.tar.gz";

`utf8proc` is in nixpkgs.

[pkgs/by-name/ut/utf8proc/package.nix](https://github.com/NixOS/nixpkgs/blob/e0ce9285c1c1414e59338522c40823904e455bf0/pkgs/by-name/ut/utf8proc/package.nix#L13-L22)

```diff
   onnxruntime,
+  utf8proc,
```

```diff
-    {
-      name = "utf8proc-2.12.0.tar.gz";
-      src = fetchurl {
-        url = "https://github.com/JuliaStrings/utf8proc/archive/refs/tags/v2.12.0.tar.gz";
-        hash = "sha256-9WQBHTiyiI1YPVELCOaf+hWqEXFV2xubSe8d/h+iURE=";
-      };
-    }
```

```diff
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_KISSFFT" "${kissfft.src}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_UTF8PROC" "${utf8proc.src}")
```

https://github.com/k2-fsa/sherpa-onnx/blob/v2.0.4/cmake/utf8proc.cmake#L52-L69
