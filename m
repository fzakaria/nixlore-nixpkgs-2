From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libindicator: rename name to pname&version
Date: Tue, 15 Feb 2022 11:04:35 +0000
Message-ID: <160010.rc806712191@nixpkgs.nixlore.dev>
In-Reply-To: <160010.patch.862bfa80641c@nixpkgs.nixlore.dev>
References: <160010@nixpkgs.nixlore.dev> <160010.patch.862bfa80641c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160010#discussion_r806712191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libindicator/default.nix b/pkgs/development/libraries/libindicator/default.nix
> @@ -5,13 +5,11 @@
> [...]
> -  versionMajor = "12.10";
> -  versionMinor = "1";
> +  pname = "libindicator-gtk${gtkVersion}";
> +  version = "12.10.1";
>  
>    src = fetchurl {
> -    url = "${meta.homepage}/${versionMajor}/${version}/+download/libindicator-${version}.tar.gz";
> +    url = "${meta.homepage}/${lib.versions.majorMinor version}/${version}/+download/libindicator-${version}.tar.gz";

```suggestion
    url = "https://launchpad.net/libindicator/${lib.versions.majorMinor version}/${version}/+download/libindicator-${version}.tar.gz";
```
