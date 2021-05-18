From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Prefer `pname` and `version` in `mkDerivation`s instead of `name`
Date: Tue, 18 May 2021 09:13:15 +0000
Message-ID: <123438.rc634195050@nixpkgs.nixlore.dev>
In-Reply-To: <123438.patch.9cc647302c89@nixpkgs.nixlore.dev>
References: <123438@nixpkgs.nixlore.dev> <123438.patch.9cc647302c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123438#discussion_r634195050
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/lighttpd/default.nix b/pkgs/servers/http/lighttpd/default.nix
> @@ -15,10 +15,11 @@ assert enableWebDAV -> libuuid != null;
> [...]
>  stdenv.mkDerivation rec {
> -  name = "lighttpd-1.4.59";
> +  pname = "lighttpd";
> +  version = "1.4.59";
>  
>    src = fetchurl {
> -    url = "https://download.lighttpd.net/lighttpd/releases-1.4.x/${name}.tar.xz";
> +    url = "https://download.lighttpd.net/lighttpd/releases-1.4.x/${pname}-${version}.tar.xz";

```suggestion
    url = "https://download.lighttpd.net/lighttpd/releases-${lib.versions.majorMinor version}.x/${pname}-${version}.tar.xz";
```
