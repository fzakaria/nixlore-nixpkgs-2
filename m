From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] generic-updater: more flexible with name, pname, version and attr path, and cleanups
Date: Wed, 28 Sep 2022 02:26:56 +0000
Message-ID: <193248.rc981882161@nixpkgs.nixlore.dev>
In-Reply-To: <193248.rc981779706@nixpkgs.nixlore.dev>
References: <193248@nixpkgs.nixlore.dev> <193248.rc981779706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193248#discussion_r981882161
X-GitHub-Login: romildo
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

Then the commit feature should not be enabled, because the update script does not provide the commit message on stdout.

Removed the commit feature.
