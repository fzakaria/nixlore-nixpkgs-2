From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: add version 1.76
Date: Thu, 22 Apr 2021 03:51:53 +0000
Message-ID: <120132.rc618061244@nixpkgs.nixlore.dev>
In-Reply-To: <120132.rc618056922@nixpkgs.nixlore.dev>
References: <120132@nixpkgs.nixlore.dev> <120132.rc618056922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120132#discussion_r618061244
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/1.76.nix b/pkgs/development/libraries/boost/1.76.nix
> @@ -0,0 +1,14 @@
> [...]
> +  version = "1.76.0";
> +
> +  src = fetchurl {
> +    urls = [
> +      "mirror://sourceforge/boost/boost_1_76_0.tar.bz2"
> +      "https://dl.bintray.com/boostorg/release/1.76.0/source/boost_1_76_0.tar.bz2"
> +    ];
> +    # SHA256 from http://www.boost.org/users/history/version_1_76_0.html

Perhaps it would be better to start fetching from https://github.com/boostorg/boost/releases instead of their sourceforge mirrors? Also i'm not sure why nixpkgs "default boost" is still 1.6. I can try to bump it, but this PR will need to go to staging or staging-next for that since it will be the mother of all mass rebuilds.
