From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libptytty: fix cross compilation, musl (dynamic), static
Date: Tue, 07 Feb 2023 15:01:21 +0000
Message-ID: <214929.rc1098780523@nixpkgs.nixlore.dev>
In-Reply-To: <214929.rc1098094241@nixpkgs.nixlore.dev>
References: <214929@nixpkgs.nixlore.dev> <214929.rc1098094241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214929#discussion_r1098780523
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libptytty/default.nix b/pkgs/development/libraries/libptytty/default.nix
> @@ -4,6 +4,8 @@
>  , cmake
>  }:
>  
> +let isCross = stdenv.hostPlatform.system != stdenv.buildPlatform.system; in

> > I actually think we need some sort of `stdenv.isCross` function. Because this isCross is always popping up in nixpkgs.
> 
> #44367

Thanks for the reference.
I don't like his reasoning though.
I still think `isCross` would be helpful.
`ripgrep` for `stdenv.buildPlatform != stdenv.hostPlatform` and the list is huge!
Also there is uncertainty on which way is correct to check for `isCross`. (Which just happened here.)
