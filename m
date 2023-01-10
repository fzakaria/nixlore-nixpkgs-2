From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] resholve: mark it as knownVulnerabilities, allow resholve-utils usage
Date: Tue, 10 Jan 2023 18:54:40 +0000
Message-ID: <210078.rc1066185488@nixpkgs.nixlore.dev>
In-Reply-To: <210078.patch.03ab899a4537@nixpkgs.nixlore.dev>
References: <210078@nixpkgs.nixlore.dev> <210078.patch.03ab899a4537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210078#discussion_r1066185488
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/resholve-utils.nix b/pkgs/development/misc/resholve/resholve-utils.nix
> @@ -181,6 +181,7 @@ rec {
>        src = unresholved;
>        inherit version pname;
>        buildInputs = [ resholve ];
> +      disallowedReferences = [ resholve ];

Setting this here to make sure that we have no runtime references to `resholve` itself.
