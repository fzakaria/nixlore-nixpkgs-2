From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Fri, 23 Jul 2021 15:02:56 +0000
Message-ID: <119638.rc675633840@nixpkgs.nixlore.dev>
In-Reply-To: <119638.patch.1ee008fcb5d2@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev> <119638.patch.1ee008fcb5d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#discussion_r675633840
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeBuildInputs = [
> +    gnutar
> +    findutils
> +  ];
> +
> +  unpackPhase = ''
> +    tar -xzpf $src
> +    find -type f -executable -exec chmod o-x,g-x-w,a-x-w '{}' \;

I think the easiest solution is a `chmod -R go-w` here to leave it out below in `installPhase` entirely :)
