From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openutau: init at 0.1.158
Date: Sun, 20 Aug 2023 15:30:17 +0000
Message-ID: <249843.rc1299395784@nixpkgs.nixlore.dev>
In-Reply-To: <249843.rc1299391674@nixpkgs.nixlore.dev>
References: <249843@nixpkgs.nixlore.dev> <249843.rc1299391674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249843#discussion_r1299395784
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/openutau/update.sh b/pkgs/applications/audio/openutau/update.sh
> @@ -0,0 +1,43 @@
> [...]
> +updated="$(cd "$nixpkgs" && update-source-version "$attr" "$version" --file="$pkgpath" --print-changes | jq -r length)"
> +
> +if [ "$updated" -eq 0 ]; then
> +    echo 'update.sh: Package version not updated, nothing to do.'
> +    exit 0
> +fi
> +
> +(cd "$(dirname "$pkgpath")" && "$(nixbuildscript "$attr.fetch-deps")" "$(dirname "$pkgpath")/deps.nix")

I don't have a strong opinion either an if the default works like this it's fine for me.
