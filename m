From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrs: 0.9.0 -> 0.9.1
Date: Tue, 19 Oct 2021 12:06:31 +0000
Message-ID: <142155.rc731793523@nixpkgs.nixlore.dev>
In-Reply-To: <142155.rc731782945@nixpkgs.nixlore.dev>
References: <142155@nixpkgs.nixlore.dev> <142155.rc731782945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142155#discussion_r731793523
X-GitHub-Login: SuperSandro2000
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

> I'll see if I can help integrating GPG verification into nix-update.

That would be a cool feature. I am not sure how to provide the key hash to nix-update.
