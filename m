From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchNextcloudApp: rewrite with fetchzip & applyPatches
Date: Sun, 02 Oct 2022 12:56:01 +0000
Message-ID: <193075.rc985235638@nixpkgs.nixlore.dev>
In-Reply-To: <193075.patch.3ca9b9a8ad1b@nixpkgs.nixlore.dev>
References: <193075@nixpkgs.nixlore.dev> <193075.patch.3ca9b9a8ad1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193075#discussion_r985235638
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix
> @@ -1,32 +1,27 @@
> [...]
> +  src = fetchzip {
>      inherit url sha256;
> +    postFetch = ''
> +      pushd $out &>/dev/null
> +      if [ ! -f ./appinfo/info.xml ]; then
> +        echo "appinfo/info.xml doesn't exist in $out, aborting!"
> +        exit 1
> +      fi

Dropping half the logic from the `installPhase` seems like it might lead to issues. Although the previous logic also seems kind of wonky. E.g. why is just taking the first `'*/appinfo/info.xml'` ok, if multiple are found?

The impression that I'm getting is that currently, one could fetch something where the actual nextcloud app isn't in the root folder and the would work, but this will stop working with these changes.
