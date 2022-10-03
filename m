From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchNextcloudApp: rewrite with fetchzip & applyPatches
Date: Mon, 03 Oct 2022 10:49:38 +0000
Message-ID: <193075.rc985645752@nixpkgs.nixlore.dev>
In-Reply-To: <193075.rc985235638@nixpkgs.nixlore.dev>
References: <193075@nixpkgs.nixlore.dev> <193075.rc985235638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193075#discussion_r985645752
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

> anything else you're missing?

Probably not. I'm not even sure that feature is even relevant/correct, as you said. Just that we probably shouldn't drop it without making sure that it's ok to do so first and maybe also documenting the changed behavior.
