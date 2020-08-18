From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.sopel: 7.0.5 -> 7.0.6
Date: Tue, 18 Aug 2020 18:15:21 +0000
Message-ID: <95689.rc472390517@nixpkgs.nixlore.dev>
In-Reply-To: <95689.patch.e83abafa1b3d@nixpkgs.nixlore.dev>
References: <95689@nixpkgs.nixlore.dev> <95689.patch.e83abafa1b3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95689#discussion_r472390517
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sopel/default.nix b/pkgs/development/python-modules/sopel/default.nix
> @@ -29,20 +30,26 @@ buildPythonPackage rec {
> [...]
>      xmltodict
>    ];
> 
>    # remove once https://github.com/sopel-irc/sopel/pull/1653 lands
>    postPatch = ''
>      substituteInPlace requirements.txt \
> -      --replace "praw<6.0.0" "praw<7.0.0"
> +      --replace "praw>=4.0.0,<6.0.0" "praw>=4.0.0,<8.0.0"

```suggestion
      --replace "praw>=4.0.0,<6.0.0" "praw"
```
Could try not locking version and just have failed tests indicate that it doesn't work.
