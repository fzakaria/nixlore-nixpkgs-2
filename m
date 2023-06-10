From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Sat, 10 Jun 2023 13:24:37 +0000
Message-ID: <226734.rc1225360910@nixpkgs.nixlore.dev>
In-Reply-To: <226734.patch.a21ee82a38fa@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev> <226734.patch.a21ee82a38fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#discussion_r1225360910
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -64,18 +112,26 @@ stdenv.mkDerivation rec {
> [...]
>      python3Packages.pybind11
>      python3Packages.packaging
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    Foundation
> +    iconv
>    ];
>  
> +  checkInputs = [ ] ++ lib.optionals pythonSupport (with python3Packages; [

```suggestion
  checkInputs = lib.optionals pythonSupport (with python3Packages; [
```
