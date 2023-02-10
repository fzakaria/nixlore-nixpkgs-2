From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ledger: 3.2.1 -> 3.3.0
Date: Fri, 10 Feb 2023 17:10:56 +0000
Message-ID: <215289.rc1103017699@nixpkgs.nixlore.dev>
In-Reply-To: <215289.patch.d1d75855afd0@nixpkgs.nixlore.dev>
References: <215289@nixpkgs.nixlore.dev> <215289.patch.d1d75855afd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215289#discussion_r1103017699
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger/default.nix b/pkgs/applications/office/ledger/default.nix
> @@ -1,30 +1,34 @@
> [...]
>  
>    buildInputs = [
> -    (boost.override { enablePython = usePython; python = python3; })
>      gmp mpfr libedit gnused
> -  ] ++ lib.optional usePython python3;
> +  ] ++ lib.optionals gpgmeSupport [
> +    gpgme
> +  ] ++ (if usePython

Could this be shortened to the following?

```suggestion
  ] ++ lib.optionals gpgmeSupport gpgme
    ++ (if usePython
```
