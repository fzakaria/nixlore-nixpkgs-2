From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] directoryListingUpdater: init; enlightenment.enlightenment: add update script
Date: Fri, 30 Sep 2022 13:39:27 +0000
Message-ID: <191369.rc984605500@nixpkgs.nixlore.dev>
In-Reply-To: <191369.rc978715746@nixpkgs.nixlore.dev>
References: <191369@nixpkgs.nixlore.dev> <191369.rc978715746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191369#discussion_r984605500
X-GitHub-Login: romildo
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

I have tried that, and it does not work, because the arguments for the update script are already being quoted by `maintainers/scripts/update.nix`:
```console
--- SHOWING ERROR LOG FOR enlightenment-0.25.4 ----------------------

+ name=
+ pname=
+ version=
+ attr_path=
+ version_lister='/nix/store/lxrc27lb3ijyvaf9vwzi6dh4jpclnd93-common-updater-scripts/bin/list-directory-versions --url='\''https://download.enlightenment.org/rel/apps/enlightenment'\'''
+ ignored_versions=
+ rev_prefix=
+ odd_unstable=
+ patchlevel_unstable=
+ [[ -n '' ]]
+ name=enlightenment-0.25.4
+ [[ -n '' ]]
+ pname=enlightenment
+ [[ -n '' ]]
+ version=0.25.4
+ [[ -n '' ]]
+ attr_path=enlightenment.enlightenment
+ echo '# enlightenment-0.25.4'
++ /nix/store/lxrc27lb3ijyvaf9vwzi6dh4jpclnd93-common-updater-scripts/bin/list-directory-versions '--url='\''https://download.enlightenment.org/rel/apps/enlightenment'\''' --pname=enlightenment --attr-path=enlightenment.enlightenment --file=update-git-commits.txt
curl: (3) URL using bad/illegal format or missing URL
+ tags=
+ '[' -n '' ']'
++ echo ''
++ /nix/store/3bb3jppylvpzx2ky1p3w3cg029hkxgz1-gnugrep-3.7/bin/grep '^[0-9]'
+ tags=
```
It seems that the url gets double escaped, maybe in https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/update.py#L196.
