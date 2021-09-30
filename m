From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Thu, 30 Sep 2021 20:26:05 +0000
Message-ID: <119638.rc719732784@nixpkgs.nixlore.dev>
In-Reply-To: <119638.rc719576541@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev> <119638.rc719576541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#discussion_r719732784
X-GitHub-Login: beardhatcode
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

During testing I noticed that some apps were placed in a folder and had a bunch of non-related stuff in the zip. This removed that. (I can't remember which app is was tho).

But, I think this can serve as a good sanity check anyway. Might help to find misconfigurations faster.
