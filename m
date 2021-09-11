From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdns: 2020-11-22 -> 2021-07-18
Date: Sat, 11 Sep 2021 20:04:40 +0000
Message-ID: <137137.rc706663846@nixpkgs.nixlore.dev>
In-Reply-To: <137137.rc706660307@nixpkgs.nixlore.dev>
References: <137137@nixpkgs.nixlore.dev> <137137.rc706660307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137137#discussion_r706663846
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/ncdns/default.nix b/pkgs/servers/dns/ncdns/default.nix
> @@ -1,27 +1,104 @@
> [...]
> +
> +  # Override the go-modules fetcher derivation to apply
> +  # upstream's patch of the crypto/x509 library.
> +  modBuildPhase = ''
> +    go mod init github.com/namecoin/x509-compressed
> +    go mod tidy
> +    go generate ./...
> +    go mod tidy

I'm following the build instructions very closely, here.
I haven't checked this particular line, but they seemed on point: in fact I tried doing things differently a couple of times and it didn't go well.
