From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init at 1.2.1
Date: Thu, 13 Jan 2022 18:06:15 +0000
Message-ID: <152160.rc784207283@nixpkgs.nixlore.dev>
In-Reply-To: <152160.rc783521842@nixpkgs.nixlore.dev>
References: <152160@nixpkgs.nixlore.dev> <152160.rc783521842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152160#discussion_r784207283
X-GitHub-Login: piegamesde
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

Am I correct that this greps for a hash mismatch in lack of proper prefetching? Maybe improve the regex so that at least we don't need to match exact line positions? (something something `got:.*\nexpected:.*`, but I hate regex)
