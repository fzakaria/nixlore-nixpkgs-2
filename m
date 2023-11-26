From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foonathan-memory: init at 0.7-3
Date: Sun, 26 Nov 2023 22:00:46 +0000
Message-ID: <254526.rc1405484741@nixpkgs.nixlore.dev>
In-Reply-To: <254526.rc1405477559@nixpkgs.nixlore.dev>
References: <254526@nixpkgs.nixlore.dev> <254526.rc1405477559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254526#discussion_r1405484741
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foonathan-memory/package.nix b/pkgs/by-name/fo/foonathan-memory/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  version = builtins.replaceStrings [ "-" ] [ "." ] version;
> +
> +  src = fetchFromGitHub {
> +    owner = "foonathan";
> +    repo = "memory";
> +    rev = "v${version}";
> +    hash = "sha256-nLBnxPbPKiLCFF2TJgD/eJKJJfzktVBW3SRW2m3WK/s=";
> +  };

We want a change in the version to be reflected in the src, not the other way around. Also, the only relevant requirements here are that the version begins with a number and does not contain capital letters, as can be seen [here](https://github.com/NixOS/nixpkgs/blob/013f0a99e56eeb1cfb44764fc0d419306b84bbe4/pkgs/README.md#package-naming). I recommend just using `version = "0.7-3"`.
