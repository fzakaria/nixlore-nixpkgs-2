From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openwebrx: 1.1.0 -> 1.2.0
Date: Thu, 23 Jun 2022 12:06:01 +0000
Message-ID: <178336.rc904937243@nixpkgs.nixlore.dev>
In-Reply-To: <178336.patch.9123ed5f368b@nixpkgs.nixlore.dev>
References: <178336@nixpkgs.nixlore.dev> <178336.patch.9123ed5f368b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178336#discussion_r904937243
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/openwebrx/default.nix b/pkgs/applications/radio/openwebrx/default.nix
> @@ -28,21 +29,27 @@ let
> [...]
> -      sha256 = "0gz4nf2frrkx1mpjfjpz2j919fkc99g5lxd8lhva3lgqyisvf4yj";
> +      rev = "b6c1fff29a1642740129969ed82152f8e2259078";
> +      sha256 = "1x5pvqr06imypb0c6fzaqn8zkck840dzklpaw4wqm6i28qf7998x";
>      };
> +    patchPhase = ''
> +      #substituteInPlace src/app/soapy_connector.cpp \
> +      #  --replace "(samples_read == SOAPY_SDR_TIMEOUT)" "(0 && samples_read == SOAPY_SDR_TIMEOUT)"
> +    '';

```suggestion
```
