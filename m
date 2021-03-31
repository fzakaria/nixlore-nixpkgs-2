From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] power-profiles-daemon: 0.1 -> 0.8
Date: Wed, 31 Mar 2021 01:59:08 +0000
Message-ID: <118065.rc604542448@nixpkgs.nixlore.dev>
In-Reply-To: <118065.rc604541555@nixpkgs.nixlore.dev>
References: <118065@nixpkgs.nixlore.dev> <118065.rc604541555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118065#discussion_r604542448
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/power-profiles-daemon/default.nix b/pkgs/os-specific/linux/power-profiles-daemon/default.nix
> @@ -42,6 +44,7 @@ stdenv.mkDerivation rec {
>      libxml2 # for xmllint for stripping GResources
>      libxslt # for xsltproc for building docs
>      gobject-introspection
> +    (buildPackages.python3Packages.python.withPackages (ps: with ps; [ python3Packages.pygobject3 ])) # for cli tool

Also I think you need to take off buildPackages, just use python3Packages alone.
