From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:14:05 +0000
Message-ID: <104662.rc528660207@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528660207
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/dash/default.nix b/pkgs/shells/dash/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "dash-0.5.11.2";
> +  pname = "dash";
> +  version = "0.5.11.2";
>  
>    src = fetchurl {
> -    url = "http://gondor.apana.org.au/~herbert/dash/files/${name}.tar.gz";
> +    url = "http://gondor.apana.org.au/~herbert/dash/files/${pname}-${version}.tar.gz";

```suggestion
    url = "http://gondor.apana.org.au/~herbert/${pname}/files/${pname}-${version}.tar.gz";
```
