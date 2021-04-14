From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bump (lib)sidplayfp
Date: Wed, 14 Apr 2021 17:16:13 +0000
Message-ID: <116826.rc613432294@nixpkgs.nixlore.dev>
In-Reply-To: <116826.patch.29072962edec@nixpkgs.nixlore.dev>
References: <116826@nixpkgs.nixlore.dev> <116826.patch.29072962edec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116826#discussion_r613432294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsidplayfp/default.nix b/pkgs/development/libraries/libsidplayfp/default.nix
> @@ -1,45 +1,88 @@
> [...]
>  
>    outputs = [ "out" ]
> -    ++ optionals docSupport [ "doc" ];
> +    ++ lib.optionals docSupport [ "doc" ];
> +
> +  configureFlags = [
> +    (lib.optionalString doCheck "--enable-tests")
> +    "--enable-hardsid"

```suggestion
  configureFlags = lib.optionals doCheck  [ "--enable-tests" ]
    ++ [ "--enable-hardsid"
```
