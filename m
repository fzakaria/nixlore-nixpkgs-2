From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Unbreak mailctl
Date: Sat, 02 Sep 2023 20:19:55 +0000
Message-ID: <252899.rc1313976674@nixpkgs.nixlore.dev>
In-Reply-To: <252899.rc1313823548@nixpkgs.nixlore.dev>
References: <252899@nixpkgs.nixlore.dev> <252899.rc1313823548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252899#discussion_r1313976674
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
> @@ -112,6 +112,7 @@ extra-packages:
>    - hspec-discover < 2.8                # 2022-04-07: Needed for tasty-hspec 1.1.6
>    - hspec-meta < 2.8                    # 2022-12-07: Needed for elmPackages.elm / hspec-discover
>    - hspec-golden == 0.1.*               # 2022-04-07: Needed for elm-format
> +  - http2 < 3.3                         # 2023-08-24: Needed for twain

From looking at twain's git history, it has depended upon http2 since version 2.0.0.0 and has had the upper bounds of http2 3.x ever since.  There is no upstream issue for migrating it to the current version of http2.
https://github.com/alexmingoia/twain/commit/2ef20f5df66d1cddb42e8b672d92267c556fdcd5#diff-99c6c7a2194a963526fd5d0f57663534b8b754f09e8ff44717397578ee585a9e
