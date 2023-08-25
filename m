From: "penalty1083" <penalty1083@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geph.{cli,gui}: 4.7.8 -> 4.10.1
Date: Fri, 25 Aug 2023 08:48:46 +0000
Message-ID: <221156.rc1305382022@nixpkgs.nixlore.dev>
In-Reply-To: <221156.rc1303665410@nixpkgs.nixlore.dev>
References: <221156@nixpkgs.nixlore.dev> <221156.rc1303665410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221156#discussion_r1305382022
X-GitHub-Login: penalty1083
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

I don't know if it's stable across pnpm versions. The same trick has been used in [pot](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/pot/default.nix) and looks like it works well. Since the store is versioned, I would expect that the format won't be changed if the store version is not changed. I'm not familiar with pnpm and this trick is borrowed from pot. I thought if the store format is changed in the future we need to pin the pnpm version, as what we do for other packages.
