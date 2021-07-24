From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Sat, 24 Jul 2021 16:29:57 +0000
Message-ID: <119638.rc676018667@nixpkgs.nixlore.dev>
In-Reply-To: <119638.rc675633840@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev> <119638.rc675633840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#discussion_r676018667
X-GitHub-Login: beardhatcode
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

Done in 98f95f9, with `chmod -R a-w $out`, not exactly the same but it seems to work for all apps I tested
