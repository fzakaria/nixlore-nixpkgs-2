From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] guile-fibers: improve build
Date: Thu, 01 Dec 2022 00:56:39 +0000
Message-ID: <188250.rc1036590954@nixpkgs.nixlore.dev>
In-Reply-To: <188250.patch.a54ca61266e6@nixpkgs.nixlore.dev>
References: <188250@nixpkgs.nixlore.dev> <188250.patch.a54ca61266e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188250#discussion_r1036590954
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-fibers/default.nix b/pkgs/development/guile-modules/guile-fibers/default.nix
> @@ -2,29 +2,40 @@
> [...]
>      rev = "v${version}";
> -    hash = "sha256-kU/ty/XRNfv3ubIwH40wZmo8MXApeduHcH2KEGqoh+Q=";
> +    hash = "sha256-jEY6i+uTqDkXZKdpK+/GRLlK7aJxkRneVZQJIE4bhlI=";
>    };
>  
> +  patches = [
> +    ./guile-fibers-epoll-instance-is-dead.patch
> +    ./guile-fibers-wait-for-io-readiness.patch

Please use `fetchpatch` for these patches.
Besides that, LGTM.
