From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coredns: add support for plugins
Date: Fri, 22 Sep 2023 15:16:35 +0000
Message-ID: <256710.rc1334520678@nixpkgs.nixlore.dev>
In-Reply-To: <256710.patch.37eb1c902257@nixpkgs.nixlore.dev>
References: <256710@nixpkgs.nixlore.dev> <256710.patch.37eb1c902257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256710#discussion_r1334520678
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/coredns/default.nix b/pkgs/servers/dns/coredns/default.nix
> @@ -16,12 +23,40 @@ buildGoModule rec {
> [...]
> +    for src in ${builtins.toString (attrsToSources externalPlugins)}; do go get $src; done
> +    go generate
> +    go mod vendor
> +  '';
> +
> +  # Copy over the lockfiles as well, because the source
> +  # doesn't contain it. The fixed-output derivation is
> +  # probably not reproducible anyway.

We should try our best to *make* it reproducible. Maybe the comment is out of date, now that we pin the versions of plugins?
