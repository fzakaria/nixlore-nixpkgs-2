From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: wrap in a separate derivation
Date: Thu, 23 Sep 2021 12:28:00 +0000
Message-ID: <137861.rc714744201@nixpkgs.nixlore.dev>
In-Reply-To: <137861.patch.2cb5bd1e35a2@nixpkgs.nixlore.dev>
References: <137861@nixpkgs.nixlore.dev> <137861.patch.2cb5bd1e35a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137861#discussion_r714744201
X-GitHub-Login: SuperSandro2000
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

Why? Hydra won't die when it needs to build this tiny package, too.
