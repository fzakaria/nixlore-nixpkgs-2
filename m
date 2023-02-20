From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/imaginary: bind to localhost by default
Date: Mon, 20 Feb 2023 18:16:53 +0000
Message-ID: <217339.rc1112232752@nixpkgs.nixlore.dev>
In-Reply-To: <217339.patch.2c92de3b26eb@nixpkgs.nixlore.dev>
References: <217339@nixpkgs.nixlore.dev> <217339.patch.2c92de3b26eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217339#discussion_r1112232752
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/imaginary.nix b/nixos/modules/services/networking/imaginary.nix
> @@ -10,9 +10,9 @@ in {
>  
>      address = mkOption {
>        type = types.str;
> -      default = "";
> +      default = "localhost";
>        description = mdDoc "Bind address. Corresponds to the `-a` flag.";

```suggestion
      description = mdDoc ''
        Bind address. Corresponds to the `-a` flag.
        Set to `""` to bind to all addresses.
      ;
```
