From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geph.{cli,gui}: 4.7.8 -> 4.10.1
Date: Wed, 20 Sep 2023 06:22:21 +0000
Message-ID: <221156.rc1331057441@nixpkgs.nixlore.dev>
In-Reply-To: <221156.rc1303665410@nixpkgs.nixlore.dev>
References: <221156@nixpkgs.nixlore.dev> <221156.rc1303665410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221156#discussion_r1331057441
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

> Good point! If you are worrying about jq changing the output format we can minimize the json after sorting the items.

Jq's compact output (`-c`) should be fine there, I don't expect that to change

> It's not easier to maintain a custom fetcher though. It's not enough to output a stable FOD, it must also work. But a home-made fetcher usually doesn't work in some cases. It's hard to write a fetcher.

If they have trouble working with the upstream tooling (e.g. in some of the npm problems we've had), it's almost universally because the upstream tooling couldn't work reproducibly in that case anyway

I've unfortunately been personally bitten enough times by custom and complex FODs in derivations like this one that I've become wary :/

> It should work, yes. But It's generally against the principle that we should avoid adding large lock files into this repo. And it means I need to use different packages from upstream.

If you're going to be this against changing it, I can still review this as-is and don't mind much. It's just going to take a bit longer to do so

I'll try to carve out extra time in the next few days to verify FOD reproducibility here (and for pot, which seemed to have been merged without verification...), since unlike input-addressed derivations, FODs have a hard requirement on byte-for-byte reproducibility
