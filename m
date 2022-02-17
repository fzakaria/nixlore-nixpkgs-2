From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdbusmenu: rename name to pname&version
Date: Thu, 17 Feb 2022 12:46:32 +0000
Message-ID: <160226.rc809011014@nixpkgs.nixlore.dev>
In-Reply-To: <160226.patch.9a1a6dbd85f0@nixpkgs.nixlore.dev>
References: <160226@nixpkgs.nixlore.dev> <160226.patch.9a1a6dbd85f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160226#discussion_r809011014
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdbusmenu/default.nix b/pkgs/development/libraries/libdbusmenu/default.nix
> @@ -7,14 +7,12 @@
> [...]
> -  versionMinor = "0";
> +  pname = let postfix = if gtkVersion == null then "glib" else "gtk${gtkVersion}";
> +          in "libdbusmenu-${postfix}";
> +  version = "16.04.0";
>  
>    src = fetchurl {
> -    url = "${meta.homepage}/${versionMajor}/${version}/+download/libdbusmenu-${version}.tar.gz";
> +    url = "${meta.homepage}/${lib.versions.majorMinor version}/${version}/+download/libdbusmenu-${version}.tar.gz";

```suggestion
    url = "https://launchpad.net/dbusmenu/${lib.versions.majorMinor version}/${version}/+download/libdbusmenu-${version}.tar.gz";
```
