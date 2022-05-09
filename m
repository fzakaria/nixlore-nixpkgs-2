From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rc: update 1.7.4 -> unstable-2021-08-03
Date: Mon, 09 May 2022 10:44:35 +0000
Message-ID: <171301.rc867878346@nixpkgs.nixlore.dev>
In-Reply-To: <171301.rc867527822@nixpkgs.nixlore.dev>
References: <171301@nixpkgs.nixlore.dev> <171301.rc867527822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171301#discussion_r867878346
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/rc/default.nix b/pkgs/shells/rc/default.nix
> @@ -1,42 +1,42 @@
> [...]
>      ] ++ lib.optionals historySupport [ "--with-history" ]
>      ++ lib.optionals (readline != null) [ "--with-edit=readline" ];
>  
> +  #reproducible-build
>    prePatch = ''
>      substituteInPlace configure.ac \
> -      --replace "date -I" "echo 2015-05-13" #reproducible-build
> +      --replace "$(git describe || echo '(git description unavailable)')" "${builtins.substring 0 7 src.rev}"

> Git is not available and fetchFromGitHub doesn't download the full repo by default

@Mindavi That was my intention. The ``git describe`` call is used exclusively for setting the ``$version`` environment variable. e.g.
1. execute ``rc``.
2. in rc's shell, run ``echo $version``.

``src.rev`` returns the same hash so I just trimmed it a bit to spare us having to do a full git clone.

> If we really need this use ´´fetchFromGitHub.rev``.

@SuperSandro2000 I'm not sure I'm following. Is something wrong with ``src.rev``?
