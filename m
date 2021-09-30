From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Thu, 30 Sep 2021 16:32:37 +0000
Message-ID: <119638.rc719576541@nixpkgs.nixlore.dev>
In-Reply-To: <119638.patch.1ee008fcb5d2@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev> <119638.patch.1ee008fcb5d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#discussion_r719576541
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  unpackPhase = ''
> +    tar -xzpf $src
> +  '';
> +
> +  installPhase = ''
> +    approot="$(dirname $(dirname $(find -path '*/appinfo/info.xml' | head -n 1)))"

Is there an app which doesn't have the `appinfo` folder in the archive root?
We are [deploying several apps](https://framagit.org/markas/infrastructure/-/blob/7e65a9050750d5e46c9fc93f1ac9af65821bea49/modules/nextcloud.nix#L10) with Nix and didn't see this kind of issues.

We could then use the `fetchzip` fetcher instead.
