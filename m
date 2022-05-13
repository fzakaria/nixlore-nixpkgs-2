From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Mathematica: refactored
Date: Fri, 13 May 2022 14:03:33 +0000
Message-ID: <172136.c1126091753@nixpkgs.nixlore.dev>
In-Reply-To: <172136@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136#issuecomment-1126091753
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have this `Mathematica...sh` so I cannot test the package (in particular, I do not know if the `... libcublas libcufft libcurand libcusparse` list is exhaustive, I assume that @herberteuler knows), but everything seems reasonable

I included the minimal working list. Below are all of the files Mathematica tries to find:
```
"Linux-x86-64" ->
        <|
        "nvcc" -> "nvcc"
        ,
        "Libraries" ->
                {       
                        "libcuda.so",
                        "libcudart*.so*",
                        "libcufft.so*",
                        "libcurand*.so*",
                        "libcublasLt*.so*",
                        "libcublas*.so*",
                        "libcusparse*.so*"
                }
        ,
        "LibrariesRegEx" ->
                {
                        "(libcuda\\.so)",
                        "(libcudart\\.so)",
                        "(libcufft\\.so)",
                        "(libcurand\\.so)",
                        "(libcublasLt\\.so)",
                        "(libcublas\\.so)",
                        "(libcusparse\\.so)"
                }
        ,
        "Directories" ->
                {
                        "/usr/lib64",
                        "/usr/lib/x86_64-linux-gnu",
                        "/usr/lib/wsl/lib",
                        "/usr/bin"
                }
        |>
|>
```
This is so we can get `InstallCUDA[]` and `CUDAQ[]` to work.

Again, I do not have cases to prove this is insufficient, but we can always extend the list when someone needs extra features.
