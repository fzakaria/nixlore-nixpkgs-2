From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] generic-updater: more flexible with name, pname, version and attr path, and cleanups
Date: Tue, 27 Sep 2022 22:27:44 +0000
Message-ID: <193248.rc981779706@nixpkgs.nixlore.dev>
In-Reply-To: <193248.patch.f15117a8740a@nixpkgs.nixlore.dev>
References: <193248@nixpkgs.nixlore.dev> <193248.patch.f15117a8740a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193248#discussion_r981779706
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/generic-updater.nix b/pkgs/common-updater/generic-updater.nix
> @@ -104,5 +111,10 @@ let
> [...]
>  
> -in
> -[ updateScript pname version attrPath versionLister ignoredVersions rev-prefix odd-unstable patchlevel-unstable ]
> +in {
> +  name = "generic-update-script";
> +  command = [ updateScript name pname version attrPath versionLister ignoredVersions rev-prefix odd-unstable patchlevel-unstable ];
> +  supportedFeatures = [
> +    "commit"

Committing is always supported, the commit feature just means that the update script will provide the commit message on stdout, see [the docs](https://github.com/NixOS/nixpkgs/commit/c1b05442ffd6cf3cf529cad469bebe8169b156e9).
