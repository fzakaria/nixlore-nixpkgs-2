From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tradingview: init at 2.6.1
Date: Tue, 10 Oct 2023 04:39:30 +0000
Message-ID: <260133.rc1351433668@nixpkgs.nixlore.dev>
In-Reply-To: <260133.r1666134767@nixpkgs.nixlore.dev>
References: <260133@nixpkgs.nixlore.dev> <260133.r1666134767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260133#discussion_r1351433668
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/finance/tradingview/default.nix b/pkgs/applications/finance/tradingview/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "tradingview";
> +  version = "2.6.1";
> +  revision = "44";
> +  src = fetchurl {
> +    url = "https://api.snapcraft.io/api/v1/snaps/download/nJdITJ6ZJxdvfu8Ch7n5kH5P99ClzBYV_${revision}.snap";
> +    sha512 = "1ddd344d68cfb24774403ce9392c100ae330db49d6e27d71c51913d6b03de69cdb5edc3b5c5c6b25d3169335836ee72ea24536a91d9be6da2f007020c3d134b5";

I converted this to a sri hash like this:

```
nix hash to-sri --type "sha512" 1ddd344d68cfb24774403ce9392c100ae330db49d6e27d71c51913d6b03de69cdb5edc3b5c5c6b25d3169335836ee72ea24536a91d9be6da2f007020c3d134b5 
sha512-Hd00TWjPskd0QDzpOSwQCuMw20nW4n1xxRkT1rA95pzbXtw7XFxrJdMWkzWDbucuokU2qR2b5tovAHAgw9E0tQ==
```

This should allow you to use the more idiomatic:
```suggestion
    hash = "sha512-Hd00TWjPskd0QDzpOSwQCuMw20nW4n1xxRkT1rA95pzbXtw7XFxrJdMWkzWDbucuokU2qR2b5tovAHAgw9E0tQ==";
```
