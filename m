From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Easier avahi/geoclue/libsecret disabling
Date: Mon, 21 Feb 2022 17:40:06 +0000
Message-ID: <148257.rc811334720@nixpkgs.nixlore.dev>
In-Reply-To: <148257.rc781622691@nixpkgs.nixlore.dev>
References: <148257@nixpkgs.nixlore.dev> <148257.rc781622691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148257#discussion_r811334720
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/remmina/default.nix b/pkgs/applications/networking/remote/remmina/default.nix
> @@ -29,15 +30,16 @@ stdenv.mkDerivation rec {
> [...]
> -  ];
> +  ] ++ optionals withLibsecret [ libsecret ];
>  
>    cmakeFlags = [
>      "-DWITH_VTE=OFF"
>      "-DWITH_TELEPATHY=OFF"
>      "-DWITH_AVAHI=OFF"
> +    "-DWITH_LIBSECRET=${if withLibsecret then "ON" else "OFF"}"

I could do it, but I'm currently somewhat busy, and noticed that it is really widespread in the tree; as such, I won't do it as part of this PR, because (1) I currently don't really have enough time to do it and (2) it is off-topic to this PR and would just cause it to affect dozens of additional packages, making it even less likely that this PR might be merged soon (because it would become too big to be reviewed in a reasonable time frame).
I might do it later, tho, and probably depending on the fact that this PR gets merged because routinely rebasing multiple treewide PRs is just too much work for me; and because this PR introduces another occurrence. Also, it might take a while until I have enough time to pull that off.
