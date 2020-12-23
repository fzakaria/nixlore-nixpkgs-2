From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.15.1 -> 4.16.1.2
Date: Wed, 23 Dec 2020 18:23:54 +0000
Message-ID: <107126.rc548114390@nixpkgs.nixlore.dev>
In-Reply-To: <107126.rc548070891@nixpkgs.nixlore.dev>
References: <107126@nixpkgs.nixlore.dev> <107126.rc548070891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107126#discussion_r548114390
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
> @@ -28,14 +29,17 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> -  postPatch = ''
> -    # For Python3, the original expression evaluates as 'python3.4' but we want 'python3.4m' here
> -    substituteInPlace configure.ac --replace 'python''${PYTHON_VERSION}' ${python.executable}
> +  # Small fixes for ndb on darwin
> +  # https://github.com/rpm-software-management/rpm/pull/1465
> +  patches = [ ./darwin.patch ];

I guess there is a danger that the upstream folks as for a change which would require me to force-push which would inadvertently kill the URL/source which would kill the build.
So it's probably better to only do that AFTER they merged it. (and leave this until then)
