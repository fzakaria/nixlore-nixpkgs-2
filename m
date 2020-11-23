From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:14:21 +0000
Message-ID: <104662.rc528660338@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528660338
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/es/default.nix b/pkgs/shells/es/default.nix
> @@ -1,12 +1,8 @@
> [...]
> -
> +stdenv.mkDerivation rec{
>    pname = "es";
> -  inherit version;
> +  version = "0.9.1";
>  
>    src = fetchurl {
>      url = "https://github.com/wryun/es-shell/releases/download/v${version}/es-${version}.tar.gz";

```suggestion
    url = "https://github.com/wryun/es-shell/releases/download/v${version}/${pname}-${version}.tar.gz";
```
