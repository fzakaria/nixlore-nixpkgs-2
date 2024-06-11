From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmo: init at 0.18.4
Date: Tue, 11 Jun 2024 21:42:09 +0000
Message-ID: <257247.rc1635510948@nixpkgs.nixlore.dev>
In-Reply-To: <257247.patch.fe25f0bf9120@nixpkgs.nixlore.dev>
References: <257247@nixpkgs.nixlore.dev> <257247.patch.fe25f0bf9120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257247#discussion_r1635510948
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cosmo/default.nix b/pkgs/development/tools/cosmo/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +    preferLocalBuild = true;
> +    dontUnpack = true;
> +
> +    src = fetchurl {
> +      inherit
> +        hash
> +        ;

```suggestion
      hash =  hashes.${system} or (throw "Unsupported system: ${system}");
```
