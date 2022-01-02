From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Sun, 02 Jan 2022 20:11:44 +0000
Message-ID: <152733.rc777249537@nixpkgs.nixlore.dev>
In-Reply-To: <152733.rc777212745@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev> <152733.rc777212745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#discussion_r777249537
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundconverter/default.nix b/pkgs/applications/audio/soundconverter/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  ];
> +
> +  checkInputs = [
> +    xvfb-run
> +  ];
> +
> +  preCheck = let
> +    gds = gsettings-desktop-schemas;

And I would disagree. Just because something repeats(twice, really) does not mean turning it into an expression involving lists, concatenation, separators, and helper functions, makes it any more readable or simpler.

Now, with your addition of `getSchemaDataDirPath` we get less boilerplate, so that's nice, but I do not think it's more readable. If we were doing more calls to `addToSearchPath` then maybe, but it just seems like premature optimization for future expansion of something that will probably not be touched for years. I'll be happy to use `getSchemaDataDirPath`, but I do think the addition of `concatMapStringsSep` and that weird `self` thing - which takes a moment to figure out why that's necessary in that form - does not help readability.

But I don't see the point of arguing about it any further, so I'll just do that once your PR is merged.
