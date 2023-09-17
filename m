From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geph.{cli,gui}: 4.7.8 -> 4.10.1
Date: Sun, 17 Sep 2023 12:59:54 +0000
Message-ID: <221156.rc1328091243@nixpkgs.nixlore.dev>
In-Reply-To: <221156.rc1303665410@nixpkgs.nixlore.dev>
References: <221156@nixpkgs.nixlore.dev> <221156.rc1303665410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221156#discussion_r1328091243
X-GitHub-Login: lilyinstarlight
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

Thank you for kind ping! ❤️ (I, uh, sometimes lose things when I get too busy and forget to come back to them)

> Instead of waiting for a "proper" solution forever, I thought it's better to merge this to unblock the update of this security-essential program.

Yes, I'd rather this be merged sooner rather than later since it fixes stuff. Which is why an update to use a custom fetcher making review slower was a bit unfortunate

> This workground works well for a long time and I bet it will work much better than a home-made, broken by design "proper" fetcher. And I don't understand why a home-made fetcher is better. If pnpm decides to change the format of the local store, then no matter how we fetch the data, we need to change our code. Instead, we can pin the pnpm version so that the format won't be changed.

I'm not sure which you're considering the home-made fetcher here (nixpkgs fetchers or the one in this PR), but we create fetchers specifically so that they have long-term reproducible output

We've had issues before where even things as dumb as structured parsers (e.g. `jq` or `yq`) subtly changed their output and broke any FOD fetchers that were transforming data with them. So when we create fetchers that always output a stable format, we don't have to care when `pnpm` or `jq` or anything updates

Pinning versions sorta helps, but then we're having to maintain old versions for not much reason when we can have purpose-built code where versions no longer matter (edit: to be clear, we do sometimes use original tooling when creating FODs, like with `cargo`, but those projects also generally explicitly promise a future-proof reproducible output, which I can't tell is the case with pnpm)
