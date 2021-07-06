From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacman: 5.2.2 -> 6.0.0
Date: Tue, 06 Jul 2021 00:36:08 +0000
Message-ID: <128939.rc664167183@nixpkgs.nixlore.dev>
In-Reply-To: <128939.patch.666468be2e8c@nixpkgs.nixlore.dev>
References: <128939@nixpkgs.nixlore.dev> <128939.patch.666468be2e8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128939#discussion_r664167183
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/pacman/default.nix b/pkgs/tools/package-management/pacman/default.nix
> @@ -1,30 +1,29 @@
> [...]
> -    sha256 = "1829jcc300fxidr3cahx5kpnxkpg500daqgn2782hg5m5ygil85v";
> +    url = "https://sources.archlinux.org/other/${pname}/${pname}-${version}.tar.xz";
> +    sha256 = "0228bn8gk25hk816x80i064nnv2mnwgmvpd4l33vsivpb844hi00";
>    };
>  
> -  enableParallelBuilding = true;
> +  nativeBuildInputs = [ pkg-config meson ninja python3 ];
> +  buildInputs = [ asciidoc gpgme curl perl libarchive openssl zlib bzip2 xz ];

```suggestion
  nativeBuildInputs = [ asciidoc pkg-config meson ninja python3 ];
  buildInputs = [ gpgme curl perl libarchive openssl zlib bzip2 xz ];
```
