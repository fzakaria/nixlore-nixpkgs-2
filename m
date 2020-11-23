From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:11:42 +0000
Message-ID: <104662.rc528658952@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528658952
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hdapsd/default.nix b/pkgs/os-specific/linux/hdapsd/default.nix
> @@ -1,11 +1,12 @@
> [...]
> +
> +stdenv.mkDerivation rec{
> +  pname = "hdapsd";
> +  version = "20141203";
>  
>    src = fetchurl {
> -    url = "https://github.com/evgeni/hdapsd/releases/download/${version}/hdapsd-${version}.tar.gz";
> +    url = "https://github.com/evgeni/hdapsd/releases/download/${version}/${pname}-${version}.tar.gz";

```suggestion
    url = "https://github.com/evgeni/${pname}/releases/download/${version}/${pname}-${version}.tar.gz";
```
