From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] directoryListingUpdater: init; enlightenment.enlightenment: add update script
Date: Fri, 30 Sep 2022 13:56:36 +0000
Message-ID: <191369.rc984624404@nixpkgs.nixlore.dev>
In-Reply-To: <191369.rc978715746@nixpkgs.nixlore.dev>
References: <191369@nixpkgs.nixlore.dev> <191369.rc978715746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191369#discussion_r984624404
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/http-updater.nix b/pkgs/common-updater/http-updater.nix
> @@ -0,0 +1,19 @@
> [...]
> +, odd-unstable ? false
> +, patchlevel-unstable ? false
> +, url ? null
> +}:
> +
> +genericUpdater {
> +  inherit pname version attrPath ignoredVersions rev-prefix odd-unstable patchlevel-unstable;
> +  versionLister = "${common-updater-scripts}/bin/list-archive-versions ${lib.optionalString (url != null) "--url=${url}"}";

The `version_lister` assignment looks a proper escaped to me. The issue is that [this line](https://github.com/NixOS/nixpkgs/blob/a5a5849f27b5053b717bbf482f2897ded1126d5a/pkgs/common-updater/generic-updater.nix#L65) attempts to have the variable tokenized, which is unsafe. Instead it should use `sh -c "$version_lister"`.
