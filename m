From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:12:32 +0000
Message-ID: <104662.rc528659395@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528659395
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iotop/default.nix b/pkgs/os-specific/linux/iotop/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  python3Packages.buildPythonApplication rec {
> -  name = "iotop-0.6";
> +  pname = "iotop";
> +  version = "0.6";
>  
>    src = fetchurl {
> -    url = "http://guichaz.free.fr/iotop/files/${name}.tar.bz2";
> +    url = "http://guichaz.free.fr/iotop/files/${pname}-${version}.tar.bz2";

```suggestion
    url = "http://guichaz.free.fr/${pname}/files/${pname}-${version}.tar.bz2";
```
