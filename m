From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Fri, 01 Jan 2021 14:49:30 +0000
Message-ID: <101071.rc550775249@nixpkgs.nixlore.dev>
In-Reply-To: <101071.patch.45e5d726b22d@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.patch.45e5d726b22d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r550775249
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/apparmor/default.nix b/pkgs/os-specific/linux/apparmor/default.nix
> @@ -26,10 +33,16 @@ let
>    };
>  
>    apparmor-sources = fetchurl {
> -    url = "https://launchpad.net/apparmor/${apparmor-series}/${apparmor-version}/+download/apparmor-${apparmor-version}.tar.gz";
> -    sha256 = "13xshy7905d9q9n8d8i0jmdi9m36wr525g4wlsp8k21n7yvvh9j4";
> +    url = "https://launchpad.net/apparmor/${apparmor-series}/${apparmor-series}.${apparmor-patchver}/+download/apparmor-${apparmor-version}.tar.gz";
> +    sha256 = "096zbg3v7b51x7f1ly61mzd3iy9alad6sd4lam98j2d6v5ragbcg";

Nitpick: Maybe the most idiomatic way here is to have `apparmor-version = "3.0.1"` instead of `-series` and `-patchver` and use `${lib.versions.majorMinor apparmor-version}` instead of `${apparmor-series}`?
