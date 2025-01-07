From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow-wifi: init at 0-unstable-2024-07-25
Date: Tue, 07 Jan 2025 09:53:31 +0000
Message-ID: <259584.rc1905192491@nixpkgs.nixlore.dev>
In-Reply-To: <259584.patch.0678e168f451@nixpkgs.nixlore.dev>
References: <259584@nixpkgs.nixlore.dev> <259584.patch.0678e168f451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259584#discussion_r1905192491
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sparrow-wifi/package.nix b/pkgs/by-name/sp/sparrow-wifi/package.nix
> @@ -0,0 +1,179 @@
> [...]
> +      url = "https://gitlab.com/kalilinux/packages/sparrow-wifi/-/raw/9b14d8f60c1de62a351edb4071ca9430db60ff6d/debian/patches/Fix-Python-3.12-Syntax-Warnings-use-raw-strings.patch";
> +      sha256 = "sha256-53TaYP5UCmsQG/nXiFfgD8ebeqrlZik/EDvxub75Lf8=";
> +    })
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace sparrow-wifi.py \
> +      --replace-fail "/usr/bin/xgps" "${gpsd}/bin/xgps"

```suggestion
      --replace-fail "/usr/bin/xgps" "${lib.getExe' gpsd "xgps"}"
```
Same below.
