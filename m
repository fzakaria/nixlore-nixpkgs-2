From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uwsgi: fix compiling against php 8, bump to 2.0.20
Date: Fri, 03 Dec 2021 00:13:23 +0000
Message-ID: <148163.rc761559590@nixpkgs.nixlore.dev>
In-Reply-To: <148163.patch.fffd75e23c02@nixpkgs.nixlore.dev>
References: <148163@nixpkgs.nixlore.dev> <148163.patch.fffd75e23c02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148163#discussion_r761559590
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/uwsgi/default.nix b/pkgs/servers/uwsgi/default.nix
> @@ -91,12 +92,15 @@ stdenv.mkDerivation rec {
> [...]
> +
>    postPatch = ''
>      for f in uwsgiconfig.py plugins/*/uwsgiplugin.py; do
>        substituteInPlace "$f" \
>          --replace pkg-config "$PKG_CONFIG"
>      done
> -  '';
> +  '' + (lib.optionalString php8 php8_no_version);

While it doesn't really change anything function-wise, this is kind of awkward to read, IMHO.

Why not just have this whole block in the `postPatch` as:
```
${lib.optionalString (lib.versionAtLeast php80.version "8") ''
  sed -e "s/ + php_version//" -i plugins/php/uwsgiplugin.py'';
''}
```
or 
```
+ (lib.optionalString (lib.versionAtLeast php80.version "8") ''
  sed -e "s/ + php_version//" -i plugins/php/uwsgiplugin.py'';
'')
```
