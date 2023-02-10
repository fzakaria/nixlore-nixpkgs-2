From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ledger: 3.2.1 -> 3.3.0
Date: Fri, 10 Feb 2023 17:12:29 +0000
Message-ID: <215289.rc1103019062@nixpkgs.nixlore.dev>
In-Reply-To: <215289.patch.d1d75855afd0@nixpkgs.nixlore.dev>
References: <215289@nixpkgs.nixlore.dev> <215289.patch.d1d75855afd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215289#discussion_r1103019062
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger/default.nix b/pkgs/applications/office/ledger/default.nix
> @@ -1,30 +1,34 @@
> [...]
>    nativeBuildInputs = [ cmake texinfo installShellFiles ];
>  
>    cmakeFlags = [
>      "-DCMAKE_INSTALL_LIBDIR=lib"
>      "-DBUILD_DOCS:BOOL=ON"
> -    (lib.optionalString usePython "-DUSE_PYTHON=true")
> +    "-DUSE_PYTHON=${if usePython then "ON" else "OFF"}"
> +    "-DUSE_GPGME=${if gpgmeSupport then "ON" else "OFF"}"

For the sake of consistency I'd like to suggest adding `:BOOL` to the cmake `-D` flag:
```suggestion
    "-DUSE_PYTHON:BOOL=${if usePython then "ON" else "OFF"}"
    "-DUSE_GPGME:BOOL=${if gpgmeSupport then "ON" else "OFF"}"
```
