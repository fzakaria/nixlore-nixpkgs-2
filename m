From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrs: 0.9.0 -> 0.9.1
Date: Tue, 19 Oct 2021 11:57:23 +0000
Message-ID: <142155.rc731786048@nixpkgs.nixlore.dev>
In-Reply-To: <142155.rc731782945@nixpkgs.nixlore.dev>
References: <142155@nixpkgs.nixlore.dev> <142155.rc731782945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142155#discussion_r731786048
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/electrs/update.sh b/pkgs/applications/blockchains/electrs/update.sh
> @@ -0,0 +1,39 @@
> [...]
> +
> +rm -rf $repo/.git
> +hash=$(nix hash path $repo)
> +
> +(cd "$nixpkgs" && update-source-version electrs "$version" "$hash")
> +sed -i 's|cargoHash = .*|cargoHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";|' "$scriptDir/default.nix"
> +echo
> +echo "electrs: $oldVersion -> $version"

This script GPG-verifies the source.
