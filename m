From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smiley-sans: init at 1.0.0
Date: Sat, 17 Dec 2022 16:53:58 +0000
Message-ID: <205307.rc1051428021@nixpkgs.nixlore.dev>
In-Reply-To: <205307.patch.558544c1b479@nixpkgs.nixlore.dev>
References: <205307@nixpkgs.nixlore.dev> <205307.patch.558544c1b479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205307#discussion_r1051428021
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/smiley-sans/default.nix b/pkgs/data/fonts/smiley-sans/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/atelier-anchor/smiley-sans/releases/download/v${version}/smiley-sans-v${version}.zip";
> +    sha256 = "sha256-gpPJuf1Eye5rP6tpaGJEUFnk2Ys0GhSNRUT5HQE2P8E=";
> +  };
> +
> +  unpackPhase = ''
> +    ${unzip}/bin/unzip $src
> +  '';

```suggestion
  src = fetchzip {
    url = "https://github.com/atelier-anchor/smiley-sans/releases/download/v${version}/smiley-sans-v${version}.zip";
    sha256 = "sha256-LE0CZkWiXjyuiEk316ABCNQL9n5GID8CipjBIu2o6uk=";
    stripRoot = false;
  };
```
