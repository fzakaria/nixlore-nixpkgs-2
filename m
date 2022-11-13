From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rqlite: init at 7.6.1
Date: Sun, 13 Nov 2022 00:32:17 +0000
Message-ID: <187962.rc1020822446@nixpkgs.nixlore.dev>
In-Reply-To: <187962.patch.64f8e4d63938@nixpkgs.nixlore.dev>
References: <187962@nixpkgs.nixlore.dev> <187962.patch.64f8e4d63938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187962#discussion_r1020822446
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/rqlite/default.nix b/pkgs/servers/sql/rqlite/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  vendorSha256 = "sha256-qirt5g7dcjAnceejrBnfhDpA4LSEj7eOuznSlfUBUgo=";
> +
> +  subPackages = [ "cmd/rqlite" "cmd/rqlited" "cmd/rqbench" ];
> +
> +  # Leaving other flags from https://github.com/rqlite/rqlite/blob/master/package.sh
> +  # since automatically retriving those is nontrivial and inessential
> +  ldflags = [
> +    "-X github.com/rqlite/rqlite/cmd.Version=${src.rev}"

```suggestion
    "-s" "-w"
    "-X github.com/rqlite/rqlite/cmd.Version=${src.rev}"
```
