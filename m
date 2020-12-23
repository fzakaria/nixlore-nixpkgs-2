From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.15.1 -> 4.16.1.2
Date: Wed, 23 Dec 2020 17:29:02 +0000
Message-ID: <107126.rc548070891@nixpkgs.nixlore.dev>
In-Reply-To: <107126.patch.08725b90e9c7@nixpkgs.nixlore.dev>
References: <107126@nixpkgs.nixlore.dev> <107126.patch.08725b90e9c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107126#discussion_r548070891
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

@SuperSandro2000 I think you mentioned on another PR that one could use fetchpatch. Is this the recommended solution for something like my linked PR?

It seems like for a PR there's a danger that it will change and thus change patch / hash?
