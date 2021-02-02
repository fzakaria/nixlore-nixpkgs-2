From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roon-server: 100700571 -> 100700710
Date: Tue, 02 Feb 2021 13:09:43 +0000
Message-ID: <111523.rc568588044@nixpkgs.nixlore.dev>
In-Reply-To: <111523.rc567702296@nixpkgs.nixlore.dev>
References: <111523@nixpkgs.nixlore.dev> <111523.rc567702296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111523#discussion_r568588044
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/roon-server/default.nix b/pkgs/servers/roon-server/default.nix
> @@ -11,11 +11,15 @@
> [...]
> +  # N.B. The URL is unstable. I've asked for them to provide a stable URL but
> +  # they have ignored me. If this package fails to build for you, you may need
> +  # to update the version and sha256.
> +  # c.f. https://community.roonlabs.com/t/latest-roon-server-is-not-available-for-download-on-nixos/118129
>    src = fetchurl {
> -    url = "http://download.roonlabs.com/updates/stable/RoonServer_linuxx64_${version}.tar.bz2";
> -    sha256 = "191vlzf10ypkk1prp6x2rszlmsihdwpd3wvgf2jg6ckwyxy2hc6k";
> +    url = "https://download.roonlabs.com/builds/RoonServer_linuxx64.tar.bz2";

This is very likely to break on the next version update. 

and they did not tell their robots.txt that.

```suggestion
    url = "https://web.archive.org/web/20210202130624/https://download.roonlabs.com/builds/RoonServer_linuxx64.tar.bz2";
```
