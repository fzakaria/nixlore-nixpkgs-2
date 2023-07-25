From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] sphinx: 5.3.0 -> 7.0.1
Date: Tue, 25 Jul 2023 17:10:21 +0000
Message-ID: <244625.rc1273855348@nixpkgs.nixlore.dev>
In-Reply-To: <244625.rc1273736436@nixpkgs.nixlore.dev>
References: <244625@nixpkgs.nixlore.dev> <244625.rc1273736436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244625#discussion_r1273855348
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
> @@ -30,38 +30,39 @@
> [...]
> -    hash = "sha256-80bVg1rfBebgSOKbWkzP84vpm39iLgM8lWlVD64nSsQ=";
> -    postFetch = ''
> -      cd $out
> -      mv tests/roots/test-images/testimäge.png \
> -        tests/roots/test-images/testimæge.png
> -      patch -p1 < ${./0001-test-images-Use-normalization-equivalent-character.patch}
> -    '';
> +    postFetch = normalizeFileNames;

Moved the block back.
