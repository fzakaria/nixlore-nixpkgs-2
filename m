From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ja2-stracciatella 0.16.1 -> 0.17.0
Date: Fri, 16 Apr 2021 22:20:32 +0000
Message-ID: <119604.rc615148759@nixpkgs.nixlore.dev>
In-Reply-To: <119604.patch.cf8ebdc9c658@nixpkgs.nixlore.dev>
References: <119604@nixpkgs.nixlore.dev> <119604.patch.cf8ebdc9c658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119604#discussion_r615148759
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ja2-stracciatella/default.nix b/pkgs/games/ja2-stracciatella/default.nix
> @@ -1,45 +1,64 @@
> [...]
> +    preBuild = ''
> +      mkdir -p $out/include/stracciatella
> +      export HEADER_LOCATION=$out/include/stracciatella/stracciatella.h
> +    '';
> +  };
> +  stringTheoryUrl = https://github.com/zrax/string_theory/archive/3.1.tar.gz;
> +  stringTheory = fetchurl {
> +    url = stringTheoryUrl;

```suggestion
  stringTheory = fetchurl {
    url = "https://github.com/zrax/string_theory/archive/3.1.tar.gz";
```

The URL needs quoting no matter this change.
