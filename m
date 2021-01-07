From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmltermwidget: fix build with gcc10
Date: Thu, 07 Jan 2021 17:21:01 +0000
Message-ID: <108691.rc553468854@nixpkgs.nixlore.dev>
In-Reply-To: <108691.rc553461907@nixpkgs.nixlore.dev>
References: <108691@nixpkgs.nixlore.dev> <108691.rc553461907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108691#discussion_r553468854
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qmltermwidget/default.nix b/pkgs/development/libraries/qmltermwidget/default.nix
> @@ -15,7 +15,14 @@ stdenv.mkDerivation {
> [...]
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-missing-includes.patch";
> +      url = "https://github.com/Swordfish90/qmltermwidget/pull/27/commits/485f8d6d841b607ba49e55a791f7f587e4e193bc.diff";
> +      sha256 = "186s8pv3642vr4lxsds919h0y2vrkl61r7wqq9mc4a5zk5vprinj";
> +    })
> +  ];
> +  postPatch = ''

Applied
