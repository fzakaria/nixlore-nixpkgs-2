From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libimobiledevice and friends: upgrade and cleanup
Date: Mon, 23 May 2022 17:04:36 +0000
Message-ID: <174072.rc879694247@nixpkgs.nixlore.dev>
In-Reply-To: <174072.rc879590367@nixpkgs.nixlore.dev>
References: <174072@nixpkgs.nixlore.dev> <174072.rc879590367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174072#discussion_r879694247
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libusbmuxd/default.nix b/pkgs/development/libraries/libusbmuxd/default.nix
> @@ -1,24 +1,44 @@
> [...]
>    };
>  
> -  nativeBuildInputs = [ autoreconfHook pkg-config ];
> -  buildInputs = [ libplist ];
> +  # write version including last tagged release so downstream package version
> +  # checks will pass
> +  postPatch = ''
> +    echo '2.0.2-${version}' > .tarball-version

If pkg-config does not like it, you can always post-process it. The important thing is that the base number will be kept up to date.

See https://nixos.org/manual/nixpkgs/stable/#var-passthru-updateScript and https://github.com/NixOS/nixpkgs
/blob/d9c647d7d8b3c1989c28cbefdfca6680f820bd23/maintainers/scripts/update.nix#L139-L171.

Yes, nixpkgs-update bot is not currently able to update this package because it will try to update the version attribute, which won’t change the `src` attribute. Adding an update script will allow it to open PRs for you the package maintainers to review. (Though that can be disabled in <https://github.com/ryantm/nixpkgs-update/blob/934b497d8e32a42238a9525126614ad74142da78/src/Skiplist.hs>.)
