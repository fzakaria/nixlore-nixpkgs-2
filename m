From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixci: 0.1.3 -> 0.2.0
Date: Wed, 27 Sep 2023 06:22:09 +0000
Message-ID: <254996.rc1338095500@nixpkgs.nixlore.dev>
In-Reply-To: <254996.patch.bc477a777bee@nixpkgs.nixlore.dev>
References: <254996@nixpkgs.nixlore.dev> <254996.patch.bc477a777bee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254996#discussion_r1338095500
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixci/default.nix b/pkgs/tools/nix/nixci/default.nix
> @@ -1,32 +1,37 @@
> [...]
>    buildInputs = [ libiconv openssl ]
>      ++ lib.optionals stdenv.isDarwin [ Security ];
>  
>    # The rust program expects an environment (at build time) that points to the
> -  # devour-flake executable.
> -  DEVOUR_FLAKE = lib.getExe devour-flake;
> +  # devour-flake flake.
> +  DEVOUR_FLAKE = fetchFromGitHub {

```suggestion
  env.DEVOUR_FLAKE = fetchFromGitHub {
```
