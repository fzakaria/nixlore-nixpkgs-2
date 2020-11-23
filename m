From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:08:51 +0000
Message-ID: <104662.rc528657395@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528657395
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dmraid/default.nix b/pkgs/os-specific/linux/dmraid/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "dmraid-1.0.0.rc16";
> +  pname = "dmraid";
> +  version = "1.0.0.rc16";
>  
>    src = fetchurl {
> -    url = "https://people.redhat.com/~heinzm/sw/dmraid/src/old/${name}.tar.bz2";
> +    url = "https://people.redhat.com/~heinzm/sw/dmraid/src/old/${pname}-${version}.tar.bz2";

```suggestion
    url = "https://people.redhat.com/~heinzm/sw/${pname}/src/old/${pname}-${version}.tar.bz2";
```
