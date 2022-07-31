From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ssl: 0.5.10 -> 0.5.11
Date: Sun, 31 Jul 2022 16:05:09 +0000
Message-ID: <182758.rc934007342@nixpkgs.nixlore.dev>
In-Reply-To: <182758.patch.95ba3d1e69e4@nixpkgs.nixlore.dev>
References: <182758@nixpkgs.nixlore.dev> <182758.patch.95ba3d1e69e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182758#discussion_r934007342
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ssl/default.nix b/pkgs/development/ocaml-modules/ssl/default.nix
> @@ -1,30 +1,38 @@
> [...]
>  
> -  useDune2 = true;
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [ dune-configurator ];
> -  propagatedBuildInputs = [openssl];
> +  propagatedBuildInputs = [ openssl ];
> +
> +  doCheck = true;

```suggestion
  doCheck = lib.versionAtLeast ocaml.version "4.06";
```
