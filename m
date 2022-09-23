From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] directoryListingUpdater: init; enlightenment.enlightenment: add update script
Date: Fri, 23 Sep 2022 16:58:52 +0000
Message-ID: <191369.rc978882039@nixpkgs.nixlore.dev>
In-Reply-To: <191369.rc978715746@nixpkgs.nixlore.dev>
References: <191369@nixpkgs.nixlore.dev> <191369.rc978715746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191369#discussion_r978882039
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

`lib.escapeShellArg`
