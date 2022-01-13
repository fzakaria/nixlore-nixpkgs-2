From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init at 1.2.1
Date: Thu, 13 Jan 2022 18:12:38 +0000
Message-ID: <152160.rc784211579@nixpkgs.nixlore.dev>
In-Reply-To: <152160.rc783521842@nixpkgs.nixlore.dev>
References: <152160@nixpkgs.nixlore.dev> <152160.rc783521842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152160#discussion_r784211579
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/funkwhale/update.sh b/pkgs/servers/web-apps/funkwhale/update.sh
> @@ -0,0 +1,40 @@
> [...]
> +      .\"sha256\" = \"$repo_hash\" | \
> +      .\"uiYarnDepsSha256\" = \"0000000000000000000000000000000000000000000000000000000000000000\"" $directory/pin.json | sponge $directory/pin.json
> +
> +  # position of line with hash is nix version dependant :(
> +  const new_offline_cache_sha256 = $(nix-build -A funkwhale 2>&1 | \
> +    tail -n 16 | \
> +    head -n 1 | \
> +    sd '\s+got:\s+' '')

I want to use prefetch-yarn-deps if possible. Grepping the hash mismatch is a bad joke.
