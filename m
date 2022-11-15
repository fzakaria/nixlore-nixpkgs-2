From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Tue, 15 Nov 2022 11:03:52 +0000
Message-ID: <199363.rc1022651098@nixpkgs.nixlore.dev>
In-Reply-To: <199363.rc1021685602@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev> <199363.rc1021685602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#discussion_r1022651098
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -294,16 +294,36 @@ in
> [...]
> +          options = {
> +            prefix = mkOption {
> +              type = types.path;
> +              description = lib.mdDoc "The prefix under which modules from this source are found.";
> +            };
> +            name = mkOption {
> +              type = with types; nullOr (strMatching "[a-zA-Z0-9._+-]+");
> +              default = null;

See the mirror [discussion](https://github.com/NixOS/nixpkgs/pull/199363#discussion_r1021733671) for `searchPath`. Technically you're right, but I think it makes sense to have module sources indexed by their name. We might find more use cases for them later than just stripping prefixes.
