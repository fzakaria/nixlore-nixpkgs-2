From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dtc: add yaml support and enable tests
Date: Thu, 08 Apr 2021 17:55:15 +0000
Message-ID: <118700.rc609957454@nixpkgs.nixlore.dev>
In-Reply-To: <118700.patch.d4b386e000bd@nixpkgs.nixlore.dev>
References: <118700@nixpkgs.nixlore.dev> <118700.patch.d4b386e000bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118700#discussion_r609957454
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dtc/default.nix b/pkgs/development/compilers/dtc/default.nix
> @@ -14,19 +12,20 @@ stdenv.mkDerivation rec {
> [...]
>  
>    postPatch = ''
>      patchShebangs pylibfdt/
>    '';
>  
> -  makeFlags = [ "PYTHON=python" ];
> +  makeFlags = [ "PYTHON=python" "check" ];
>    installFlags = [ "INSTALL=install" "PREFIX=$(out)" "SETUP_PREFIX=$(out)" ];

```suggestion
  makeFlags = [ "PYTHON=python" ];
  installFlags = [ "INSTALL=install" "PREFIX=$(out)" "SETUP_PREFIX=$(out)" ];

  doCheck = true;
```

We have a `checkPhase` built-in so this is a less surprising way to make sure checks are run
