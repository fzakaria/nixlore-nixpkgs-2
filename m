From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geph.{cli,gui}: 4.7.8 -> 4.10.1
Date: Mon, 28 Aug 2023 14:13:21 +0000
Message-ID: <221156.rc1307483260@nixpkgs.nixlore.dev>
In-Reply-To: <221156.rc1303665410@nixpkgs.nixlore.dev>
References: <221156@nixpkgs.nixlore.dev> <221156.rc1303665410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221156#discussion_r1307483260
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

Hmmm, I'll try to look at the pnpm documentation and do testing to confirm whether that is the case in the next week or so

Either way though, until we have an official fetcher though it might be best to avoid these custom fetchers if they aren't vetted
