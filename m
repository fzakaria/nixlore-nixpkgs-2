From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmcp: init at unstable-2020-10-10
Date: Thu, 23 Jun 2022 02:01:43 +0000
Message-ID: <178509.rc904452297@nixpkgs.nixlore.dev>
In-Reply-To: <178509.rc903233618@nixpkgs.nixlore.dev>
References: <178509@nixpkgs.nixlore.dev> <178509.rc903233618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178509#discussion_r904452297
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/x11/xmcp/default.nix b/pkgs/tools/x11/xmcp/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "ee56225f1665f9edc04fe5c165809f2fe160a420";
> +    sha256 = "sha256-B3YkYrVEg6UJ2ApaVook4N2XvrCboxDMUG5CN9I79Sg=";
> +  };
> +
> +  buildInputs = [ libX11 ];
> +
> +  installPhase = ''
> +    install -Dm755 xmcp $out/bin/xmcp

> Aren't hooks supposed to just add pre/post directives to the install phase without directly overriding it?

Yes!
And this is the exact reason they should be put in every custom `????phase`s.

Other people can write overlays above Nixpkgs, and decorating custom phases with pre- and post hooks keeps the expression composable.
