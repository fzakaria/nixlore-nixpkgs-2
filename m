From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ledger: 3.2.1 -> 3.3.0
Date: Wed, 08 Feb 2023 13:07:06 +0000
Message-ID: <215289.rc1100112652@nixpkgs.nixlore.dev>
In-Reply-To: <215289.rc1100027899@nixpkgs.nixlore.dev>
References: <215289@nixpkgs.nixlore.dev> <215289.rc1100027899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215289#discussion_r1100112652
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger/default.nix b/pkgs/applications/office/ledger/default.nix
> @@ -1,23 +1,24 @@
> [...]
>  
>    buildInputs = [
> -    (boost.override { enablePython = usePython; python = python3; })
>      gmp mpfr libedit gnused
> -  ] ++ lib.optional usePython python3;
> +  ] ++ (if usePython
> +        then [ python3 (boost.override { enablePython = usePython; python = python3; })]
> +        else [ boost ]);

I added it to make the default expression don't depend on python. For those who want to use the python bindings, it's still available on `python3Packages.ledger`
