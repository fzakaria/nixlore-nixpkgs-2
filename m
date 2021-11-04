From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Thu, 04 Nov 2021 22:09:36 +0000
Message-ID: <144253.rc743237620@nixpkgs.nixlore.dev>
In-Reply-To: <144253.patch.21ca2dec9ffc@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev> <144253.patch.21ca2dec9ffc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#discussion_r743237620
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -28,12 +31,57 @@ buildPythonPackage rec {
> [...]
>      scipy
>      h5py
> +    cppe
>    ];
>  
> +  checkInputs = [ nose nose-exclude ];
> +
>    PYSCF_INC_DIR="${libcint}:${libxc}:${xcfun}";

```suggestion
  PYSCF_INC_DIR="${libcint}:${libxc}:${xcfun}";
```
I think this should be a ``preBuild`` export?
