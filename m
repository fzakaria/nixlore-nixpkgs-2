From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libimobiledevice and friends: upgrade and cleanup
Date: Mon, 23 May 2022 20:46:59 +0000
Message-ID: <174072.rc879853263@nixpkgs.nixlore.dev>
In-Reply-To: <174072.rc879590367@nixpkgs.nixlore.dev>
References: <174072@nixpkgs.nixlore.dev> <174072.rc879590367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174072#discussion_r879853263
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

Even then, the update script will make it easier than manually updating base version, commit hash and output hash. And nixpkgs-update is going to gain support for updating packages from git eventually, so you will need to blacklist these either way. (Just a suggestion, maintainers are the final arbiters.)
