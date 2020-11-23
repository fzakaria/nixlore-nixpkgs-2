From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:06:54 +0000
Message-ID: <104662.rc528656466@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528656466
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/autofs/default.nix b/pkgs/os-specific/linux/autofs/default.nix
> @@ -1,14 +1,12 @@
> [...]
>    version = "5.1.6";
> -  name = "autofs-${version}";
> -in stdenv.mkDerivation {
> -  inherit name;
>  
>    src = fetchurl {
> -    url = "mirror://kernel/linux/daemons/autofs/v5/${name}.tar.xz";
> +    url = "mirror://kernel/linux/daemons/autofs/v5/${pname}-${version}.tar.xz";

```suggestion
    url = "mirror://kernel/linux/daemons/${pname}/v5/${pname}-${version}.tar.xz";
```
