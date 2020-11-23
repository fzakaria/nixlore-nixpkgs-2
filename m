From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:12:46 +0000
Message-ID: <104662.rc528659517@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528659517
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ipsec-tools/default.nix b/pkgs/os-specific/linux/ipsec-tools/default.nix
> @@ -7,10 +7,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "ipsec-tools-0.8.2";
> +  pname = "ipsec-tools";
> +  version = "0.8.2";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/ipsec-tools/${name}.tar.bz2";
> +    url = "mirror://sourceforge/ipsec-tools/${pname}-${version}.tar.bz2";

```suggestion
    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.bz2";
```
