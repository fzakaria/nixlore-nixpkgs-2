From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p4: 2021.2.2201121 -> 2022.1.2305383, build from source and remove unfree binaries
Date: Sat, 08 Oct 2022 00:20:17 +0000
Message-ID: <190105.rc990560012@nixpkgs.nixlore.dev>
In-Reply-To: <190105.patch.2576bb2c1831@nixpkgs.nixlore.dev>
References: <190105@nixpkgs.nixlore.dev> <190105.patch.2576bb2c1831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190105#discussion_r990560012
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/p4/default.nix b/pkgs/applications/version-management/p4/default.nix
> @@ -1,31 +1,108 @@
> [...]
> +    # Upstream replaces minor versions, so use cached URL.
> +    url = "https://web.archive.org/web/20220901184735/https://ftp.perforce.com/perforce/r22.1/bin.tools/p4source.tgz";
> +    sha256 = "27ab3ddd7b178b05cf0b710e941650dac0688d294110ebafda9027732c0944c6";
>    };
>  
> -  sourceRoot = ".";
> +  buildInputs = lib.optionals stdenv.isDarwin [ CoreServices Foundation Security ];
> +  nativeBuildInputs = [ jam ];

```suggestion
  nativeBuildInputs = [ jam ];

  buildInputs = lib.optionals stdenv.isDarwin [ CoreServices Foundation Security ];
```
