From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coredns: add support for plugins
Date: Fri, 22 Sep 2023 18:31:38 +0000
Message-ID: <256710.rc1334706433@nixpkgs.nixlore.dev>
In-Reply-To: <256710.patch.37eb1c902257@nixpkgs.nixlore.dev>
References: <256710@nixpkgs.nixlore.dev> <256710.patch.37eb1c902257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256710#discussion_r1334706433
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/coredns/default.nix b/pkgs/servers/dns/coredns/default.nix
> @@ -16,19 +23,44 @@ buildGoModule rec {
> [...]
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
>    outputs = [ "out" "man" ];
>  
> +  # Override the go-modules fetcher derivation to fetch plugins
> +  modBuildPhase = ''
> +    for plugin in ${builtins.toString (attrsToPlugins externalPlugins)}; do echo $plugin >> plugin.cfg; done

Extreme nit: You can build the entire string in Nix and then only echo once. But this is fine and matches the loop below it.
