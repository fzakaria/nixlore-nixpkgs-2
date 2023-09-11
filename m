From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_21: install from distpack archive
Date: Mon, 11 Sep 2023 06:07:38 +0000
Message-ID: <254497.rc1321033512@nixpkgs.nixlore.dev>
In-Reply-To: <254497.patch.f1bdc0ad0a98@nixpkgs.nixlore.dev>
References: <254497@nixpkgs.nixlore.dev> <254497.patch.f1bdc0ad0a98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254497#discussion_r1321033512
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.21.nix b/pkgs/development/compilers/go/1.21.nix
> @@ -132,34 +128,19 @@ stdenv.mkDerivation rec {
> [...]
> -    ${lib.optionalString (!(GOHOSTARCH == GOARCH && GOOS == GOHOSTOS)) ''
> -      rm -rf pkg/${GOOS}_${GOARCH} pkg/tool/${GOOS}_${GOARCH}
> -    ''}
> -  '');
> -
> +  # NB the first line of the VERSION file is the Go version, additional lines
> +  # are 'key value' pairs setting other data.
> +  # See also https://pkg.go.dev/cmd/distpack

This comment isn't needed now.
```suggestion
```
