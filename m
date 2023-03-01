From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ruby_3_1: 3.1.2 -> 3.1.3, ruby_3_2: init at 3.2.1
Date: Wed, 01 Mar 2023 10:55:58 +0000
Message-ID: <218114.rc1121521422@nixpkgs.nixlore.dev>
In-Reply-To: <218114.patch.57ecdd6abdcb@nixpkgs.nixlore.dev>
References: <218114@nixpkgs.nixlore.dev> <218114.patch.57ecdd6abdcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218114#discussion_r1121521422
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -113,6 +110,14 @@ let
> [...]
>  
> +        cargoRoot = if yjitSupport then "yjit" else null;
> +
> +        cargoDeps = if yjitSupport then rustPlatform.fetchCargoTarball {
> +          inherit src;
> +          sourceRoot = "${pname}-${version}/${cargoRoot}";
> +          sha256 = cargoSha256;
> +        } else null;

```suggestion
        cargoRoot = lib.optionalString yjitSupport "yjit";

        cargoDeps = if yjitSupport then rustPlatform.fetchCargoTarball {
          inherit src;
          sourceRoot = "${pname}-${version}/${cargoRoot}";
          sha256 = cargoSha256;
        } else null;
```
since we are doing a mass rebuild anyway we can also use our lib help functions. Not sure what is the right one for cargoDeps.
