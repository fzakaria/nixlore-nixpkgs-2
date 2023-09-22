From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coredns: add support for plugins
Date: Fri, 22 Sep 2023 15:18:19 +0000
Message-ID: <256710.rc1334522819@nixpkgs.nixlore.dev>
In-Reply-To: <256710.patch.37eb1c902257@nixpkgs.nixlore.dev>
References: <256710@nixpkgs.nixlore.dev> <256710.patch.37eb1c902257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256710#discussion_r1334522819
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/coredns/default.nix b/pkgs/servers/dns/coredns/default.nix
> @@ -16,12 +23,40 @@ buildGoModule rec {
> [...]
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    chmod -R u+w vendor
> +    mv -t . vendor/go.{mod,sum} vendor/plugin.cfg
> +
> +    go generate
> +    go install

Can this be implemented by simply adding to `preBuild`? This all seems like prebuild things and wouldn't require overriding `buildPhase` entirely.
