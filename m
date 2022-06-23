From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serfdom: 0.8.1 -> 0.9.8
Date: Thu, 23 Jun 2022 20:26:55 +0000
Message-ID: <176911.rc905434584@nixpkgs.nixlore.dev>
In-Reply-To: <176911.patch.9741b60e0249@nixpkgs.nixlore.dev>
References: <176911@nixpkgs.nixlore.dev> <176911.patch.9741b60e0249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176911#discussion_r905434584
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/serf/default.nix b/pkgs/servers/serf/default.nix
> @@ -1,23 +1,41 @@
> [...]
> +  subPackages = [ "cmd/serf" ];
> +
> +  ldflags = lib.mapAttrsToList
> +    (n: v: "-X github.com/hashicorp/serf/version.${n}=${v}") {
> +      GitCommit = rev;
> +      Version = version;
> +      VersionPrerelease = "";
> +    };

why do we need this? can you add a comment?
