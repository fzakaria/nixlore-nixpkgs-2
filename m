From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] spacenav: init package and module
Date: Thu, 30 Jul 2020 13:55:05 +0000
Message-ID: <94234.rc463013657@nixpkgs.nixlore.dev>
In-Reply-To: <94234.patch.9283e339e47f@nixpkgs.nixlore.dev>
References: <94234@nixpkgs.nixlore.dev> <94234.patch.9283e339e47f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94234#discussion_r463013657
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/spacenav/spnavcfg.nix b/pkgs/misc/spacenav/spnavcfg.nix
> @@ -0,0 +1,16 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  pname = "spnavcfg";
> +  version = "0.3";
> +  src = fetchurl {
> +    url = "https://github.com/FreeSpacenav/spnavcfg/releases/download/spnavcfg-0.3/spnavcfg-0.3.tar.gz";
> +    sha256 = "1msbxb6i01irrc5b5dvbxirwzf415y9cbdh8pz046hmx9s6hp5ac";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "FreeSpacenav";
    repo = pname;
    rev = "v${version}";
    sha256 = "xxx";
```
