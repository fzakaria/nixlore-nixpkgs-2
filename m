From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitmask-vpn: init at 0.21.6
Date: Fri, 17 Sep 2021 13:21:54 +0000
Message-ID: <137247.rc711050667@nixpkgs.nixlore.dev>
In-Reply-To: <137247.rc710445057@nixpkgs.nixlore.dev>
References: <137247@nixpkgs.nixlore.dev> <137247.rc710445057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137247#discussion_r711050667
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bitmask-vpn/default.nix b/pkgs/tools/networking/bitmask-vpn/default.nix
> @@ -0,0 +1,158 @@
> [...]
> +    runHook preBuild
> +
> +    make gen_providers_json
> +    make generate
> +    # Remove timestamps in comments
> +    sed -i -e '/^\/\//d' pkg/config/version/version.go
> +
> +    make build

@SuperSandro2000, thanks for the suggestion, unfortunately the `Makefile`'s rules are not thread-safe; I've added a comment to explain why `-j` can't be used here.
