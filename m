From: "vroad" <vroad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools.streamLayeredImage: add fakeRootCommands option
Date: Fri, 19 Mar 2021 02:09:24 +0000
Message-ID: <116749.rc597359975@nixpkgs.nixlore.dev>
In-Reply-To: <116749.rc597027768@nixpkgs.nixlore.dev>
References: <116749@nixpkgs.nixlore.dev> <116749.rc597027768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116749#discussion_r597359975
X-GitHub-Login: vroad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -764,18 +768,24 @@ rec {
> [...]
> -          tar \
> -            --sort name \
> -            --owner 0 --group 0 --mtime "@$SOURCE_DATE_EPOCH" \
> -            --hard-dereference \
> -            -C old_out \
> -            -cf $out/layer.tar .
> +          fakeroot bash -c '
> +            set -e

That seems better as it makes many utility functions available to fakeRootCommands. I changed that line to `source $stdenv/setup`.
