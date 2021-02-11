From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: build cargoDeps with `pname`
Date: Thu, 11 Feb 2021 15:00:47 +0000
Message-ID: <112764.rc574570000@nixpkgs.nixlore.dev>
In-Reply-To: <112764.patch.92da5f209c8a@nixpkgs.nixlore.dev>
References: <112764@nixpkgs.nixlore.dev> <112764.patch.92da5f209c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112764#discussion_r574570000
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -60,7 +60,8 @@ let
>  
>    cargoDeps = if cargoVendorDir == null
>      then fetchCargoTarball ({
> -        inherit name src srcs sourceRoot unpackPhase cargoUpdateHook;
> +        inherit src srcs sourceRoot unpackPhase cargoUpdateHook;
> +        name = args.pname;

Not every package will have a pname, we can fall back to the `name` if it isn't set:

 ```suggestion
         name = args.pname or args.name;
```

Example:

```
nix-repl> args = { name = "foo"; }

nix-repl> args.pname or args.name  
"foo"
```
