From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.qttools: Add option for building qdoc
Date: Sun, 03 Dec 2023 18:59:42 +0000
Message-ID: <245379.rc1413182641@nixpkgs.nixlore.dev>
In-Reply-To: <245379.patch.954cea5708a7@nixpkgs.nixlore.dev>
References: <245379@nixpkgs.nixlore.dev> <245379.patch.954cea5708a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245379#discussion_r1413182641
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qttools.nix b/pkgs/development/libraries/qt-5/modules/qttools.nix
> @@ -1,8 +1,20 @@
> [...]
>  qtModule {
>    pname = "qttools";
>    propagatedBuildInputs = [ qtbase qtdeclarative ];
> +  buildInputs = lib.optionals withClang [
> +    llvmPackages.libclang
> +    llvmPackages.libllvm
> +  ];
>    outputs = [ "out" "dev" "bin" ];

```suggestion
  outputs = [ "out" "dev" "bin" ];

  buildInputs = lib.optionals withClang [
    llvmPackages.libclang
    llvmPackages.libllvm
  ];

  propagatedBuildInputs = [ qtbase qtdeclarative ];
```
lets create some standard ordering here
