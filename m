From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchNextcloudApp: rewrite with fetchzip & applyPatches
Date: Fri, 07 Oct 2022 08:10:35 +0000
Message-ID: <193075.rc989815339@nixpkgs.nixlore.dev>
In-Reply-To: <193075.rc985235638@nixpkgs.nixlore.dev>
References: <193075@nixpkgs.nixlore.dev> <193075.rc985235638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193075#discussion_r989815339
X-GitHub-Login: Ma27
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

ping @beardhatcode would be cool to get an example to sort the special-case (and the behavior of the new implementation out) before merging :)
