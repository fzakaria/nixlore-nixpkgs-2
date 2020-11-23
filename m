From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:09:00 +0000
Message-ID: <104662.rc528657452@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528657452
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/drbd/default.nix b/pkgs/os-specific/linux/drbd/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "drbd-8.4.4";
> +  pname = "drbd";
> +  version = "8.4.4";
>  
>    src = fetchurl {
> -    url = "http://oss.linbit.com/drbd/8.4/${name}.tar.gz";
> +    url = "http://oss.linbit.com/drbd/8.4/${pname}-${version}.tar.gz";

```suggestion
    url = "http://oss.linbit.com/${pname}/8.4/${pname}-${version}.tar.gz";
```
