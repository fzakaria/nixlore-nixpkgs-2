From: "93221" <93221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geph.{cli,gui}: 4.7.8 -> 4.10.1
Date: Wed, 20 Sep 2023 03:55:46 +0000
Message-ID: <221156.rc1330947627@nixpkgs.nixlore.dev>
In-Reply-To: <221156.rc1303665410@nixpkgs.nixlore.dev>
References: <221156@nixpkgs.nixlore.dev> <221156.rc1303665410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221156#discussion_r1330947627
X-GitHub-Login: 93221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/geph/default.nix b/pkgs/applications/networking/geph/default.nix
> @@ -50,52 +54,101 @@ in
> [...]
> +          jq --sort-keys . $f | sponge $f
> +        done
>        '';
> +
> +      dontFixup = true;
> +      outputHashMode = "recursive";
> +      outputHash = "sha256-iQsCgx1J+Rd706jtG7X0/bXPP4GuugCV1T8cUl+xabM=";
>      };

> We've had issues before where even things as dumb as structured parsers (e.g. jq or yq) subtly changed their output and broke any FOD fetchers that were transforming data with them. So when we create fetchers that always output a stable format, we don't have to care when pnpm or jq or anything updates

Good point! If you are worrying about jq changing the output format we can minimize the json after sorting the items.

> Pinning versions sorta helps, but then we're having to maintain old versions for not much reason when we can have purpose-built code where versions no longer matter (edit: to be clear, we do sometimes use original tooling when creating FODs, like with cargo, but those projects also generally explicitly promise a future-proof reproducible output, which I can't tell is the case with pnpm)

It's not easier to maintain a custom fetcher though. It's not enough to output a stable FOD, it must also work. But a home-made fetcher usually doesn't work in some cases. It's hard to write a correct fetcher.

> As for unblocking this PR, would you be open to just switching it back to the package-lock.json approach for now and work on the pnpm fetcher in a new PR?

It should work, yes. But It's generally against the principle that we should avoid adding large lock files into this repo. And it means I need to use different packages from upstream.
