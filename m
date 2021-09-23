From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: remove null check, build on hydra
Date: Thu, 23 Sep 2021 12:35:15 +0000
Message-ID: <139155.rc714749839@nixpkgs.nixlore.dev>
In-Reply-To: <139155.patch.3bfbe11864a3@nixpkgs.nixlore.dev>
References: <139155@nixpkgs.nixlore.dev> <139155.patch.3bfbe11864a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139155#discussion_r714749839
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-index/wrapper.nix b/pkgs/tools/package-management/nix-index/wrapper.nix
> @@ -12,8 +11,4 @@ symlinkJoin {
>      wrapProgram $out/bin/nix-index \
>        --prefix PATH : ${lib.makeBinPath [ nix ]}
>    '';
> -
> -  meta = nix-index-unwrapped.meta // {
> -    hydraPlatforms = [];
> -  };

Don't we still want to keep `nix-index-unwrapped`'s `meta`?

Also, why build on Hydra? `symlinkJoin` sets `allowSubstitutes` to `false` by default.
