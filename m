From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdns: 2020-11-22 -> 2021-07-18
Date: Sat, 11 Sep 2021 19:29:48 +0000
Message-ID: <137137.rc706660261@nixpkgs.nixlore.dev>
In-Reply-To: <137137.patch.7a9f5d69c88e@nixpkgs.nixlore.dev>
References: <137137@nixpkgs.nixlore.dev> <137137.patch.7a9f5d69c88e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137137#discussion_r706660261
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/ncdns/default.nix b/pkgs/servers/dns/ncdns/default.nix
> @@ -1,27 +1,104 @@
> [...]
> +    go generate ./...
> +    go mod tidy
> +
> +    cd ncdns
> +    go mod init github.com/namecoin/ncdns
> +    go mod edit \
> +      -replace github.com/coreos/go-systemd=github.com/coreos/go-systemd/v22@latest \
> +      -replace github.com/namecoin/x509-compressed=/build/source

Please use $NIX_BUILD_TOP.
