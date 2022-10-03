From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchNextcloudApp: rewrite with fetchzip & applyPatches
Date: Mon, 03 Oct 2022 08:58:55 +0000
Message-ID: <193075.rc985537430@nixpkgs.nixlore.dev>
In-Reply-To: <193075.rc985235638@nixpkgs.nixlore.dev>
References: <193075@nixpkgs.nixlore.dev> <193075.rc985235638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193075#discussion_r985537430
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

> The reason is that some tarballs had the appinfo in their root, while others had it in a folder, and yet others had it in a folder in a folder.

Can you point me to such an example, please?

> E.g. why is just taking the first '*/appinfo/info.xml' ok, if multiple are found?

I'm not sure if that's even possible. The previous behavior of just installing a single app even if multiple are in the tarball seems unexpected anyways. I guess if we allow `*/appinfo/info.xml` to exist, we should error out instead IMHO.

> Dropping half the logic from the installPhase seems like it might lead to issues

Just to make sure I'm not missing something, except from the appinfo/info.xml location we're currently discussing, anything else you're missing?
