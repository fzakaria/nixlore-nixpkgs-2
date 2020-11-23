From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:04:59 +0000
Message-ID: <104662.rc528655438@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528655438
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/bluefish/default.nix b/pkgs/applications/editors/bluefish/default.nix
> @@ -3,10 +3,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "bluefish-2.2.12";
> +  pname = "bluefish";
> +  version = "2.2.12";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/bluefish/${name}.tar.bz2";
> +    url = "mirror://sourceforge/bluefish/${pname}-${version}.tar.bz2";

```suggestion
    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.bz2";
```
