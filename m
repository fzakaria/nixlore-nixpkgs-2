From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nasin-nanpa: init at 2.5.1
Date: Mon, 31 Oct 2022 20:05:29 +0000
Message-ID: <194817.rc1009820757@nixpkgs.nixlore.dev>
In-Reply-To: <194817.patch.c5ec1baa8f23@nixpkgs.nixlore.dev>
References: <194817@nixpkgs.nixlore.dev> <194817.patch.c5ec1baa8f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194817#discussion_r1009820757
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nasin-nanpa/default.nix b/pkgs/data/fonts/nasin-nanpa/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    (fetchurl {
> +      name = "${pname}.otf";
> +      url = "https://github.com/ETBCOR/${pname}/releases/download/n${version}/${pname}-${version}.otf";
> +      hash = "sha256-++uOrqFzQ6CB/OPEmBivpjMfAtFk3PSsCNpFBjOtGEg=";
> +    })
> +    (fetchurl {
> +      name = "${pname}-lasina-kin.otf";
> +      url = "https://github.com/ETBCOR/${pname}/releases/download/n${version}/${pname}-${version}-lasina-kin.otf";

```suggestion
      name = "nasin-nanpa.otf";
      url = "https://github.com/ETBCOR/nasin-nanpa/releases/download/n${version}/nasin-nanpa-${version}.otf";
      hash = "sha256-++uOrqFzQ6CB/OPEmBivpjMfAtFk3PSsCNpFBjOtGEg=";
    })
    (fetchurl {
      name = "nasin-nanpa-lasina-kin.otf";
      url = "https://github.com/ETBCOR/nasin-nanpa/releases/download/n${version}/nasin-nanpa-${version}-lasina-kin.otf";
```
Substituting pname wherever possible just makes the code harder to read
