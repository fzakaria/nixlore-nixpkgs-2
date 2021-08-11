From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.connexion: 2.7.0 -> 2.9.0
Date: Wed, 11 Aug 2021 18:13:06 +0000
Message-ID: <133333.rc687064677@nixpkgs.nixlore.dev>
In-Reply-To: <133333.rc686042798@nixpkgs.nixlore.dev>
References: <133333@nixpkgs.nixlore.dev> <133333.rc686042798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133333#discussion_r687064677
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/connexion/default.nix b/pkgs/development/python-modules/connexion/default.nix
> @@ -54,6 +55,15 @@ buildPythonPackage rec {
>      testfixtures
>    ];
>  
> +  patches = [
> +    # No minor release for later versions, https://github.com/zalando/connexion/pull/1402
> +    (fetchpatch {
> +      name = "switch-to-poetry-core.patch";
> +      url = "https://github.com/zalando/connexion/commit/4a225d554d915fca17829652b7cb8fe119e14b37.patch";

Thanks, this was indeed a stale comment.
