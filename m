From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ledger: 3.2.1 -> 3.3.0
Date: Sun, 12 Feb 2023 04:35:48 +0000
Message-ID: <215289.rc1103733734@nixpkgs.nixlore.dev>
In-Reply-To: <215289.rc1103017699@nixpkgs.nixlore.dev>
References: <215289@nixpkgs.nixlore.dev> <215289.rc1103017699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215289#discussion_r1103733734
X-GitHub-Login: marsam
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

I prefer `optionals` https://discourse.nixos.org/t/lib-optional-considered-harmful/7081
