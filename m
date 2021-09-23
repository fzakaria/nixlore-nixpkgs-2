From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: wrap in a separate derivation
Date: Thu, 23 Sep 2021 12:33:00 +0000
Message-ID: <137861.rc714748086@nixpkgs.nixlore.dev>
In-Reply-To: <137861.rc714744201@nixpkgs.nixlore.dev>
References: <137861@nixpkgs.nixlore.dev> <137861.rc714744201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137861#discussion_r714748086
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-index/wrapper.nix b/pkgs/tools/package-management/nix-index/wrapper.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +  postBuild = ''
> +    wrapProgram $out/bin/nix-index \
> +      --prefix PATH : ${lib.makeBinPath [ nix ]}
> +  '';
> +
> +  meta = nix-index-unwrapped.meta // {
> +    hydraPlatforms = [];

It has `allowSubstitutes = false;` so there's no reason to build it on Hydra, I think? Also, tiny packages may add up.
