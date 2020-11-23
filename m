From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:00:09 +0000
Message-ID: <104662.rc528652902@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528652902
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mikmod/default.nix b/pkgs/applications/audio/mikmod/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "mikmod-3.2.8";
> +  pname = "mikmod";
> +  version = "3.2.8";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/mikmod/${name}.tar.gz";
> +    url = "mirror://sourceforge/mikmod/${pname}-${version}.tar.gz";

```suggestion
    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.gz";
```
