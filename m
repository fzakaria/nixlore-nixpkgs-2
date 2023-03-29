From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirrors: add cran mirrors
Date: Wed, 29 Mar 2023 00:42:59 +0000
Message-ID: <222993.c1487786849@nixpkgs.nixlore.dev>
In-Reply-To: <222993@nixpkgs.nixlore.dev>
References: <222993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222993#issuecomment-1487786849
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know anything about artifactory so I don't have any good
suggestions. Note though that as hydra builds (almost) the rPackages
tree the source tarballs are available on the cache, e.g.,:

    ❯ nix path-info -sh --store https://cache.nixos.org /nix/store/xnigj5gi6vnn7ywc7df3m4lvhyq7vmly-ggplot2_3.4.1.tar.gz
    /nix/store/xnigj5gi6vnn7ywc7df3m4lvhyq7vmly-ggplot2_3.4.1.tar.gz           3.0M

So maybe if you can proxy the cache with artifactory you don't need to
make any explicit changes?

The exception is the Bioconductor datasets which aren't built by hydra.
