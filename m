From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geph.{cli,gui}: 4.7.8 -> 4.10.1
Date: Thu, 24 Aug 2023 00:33:00 +0000
Message-ID: <221156.rc1303665410@nixpkgs.nixlore.dev>
In-Reply-To: <221156.patch.8f68c2d142d6@nixpkgs.nixlore.dev>
References: <221156@nixpkgs.nixlore.dev> <221156.patch.8f68c2d142d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221156#discussion_r1303665410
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

Is `pnpm` reproducible like this? I imagine it's stable for a given version, but I would be interested to know if this output is stable across pnpm versions

If I find time I'll do some testing myself, but I'm admittedly not as familiar with pnpm and I don't know if they guarantee a particular store layout that's byte-for-byte reproducible (after removing timestamps and sorting keys that is, as this implementation seems to do)
