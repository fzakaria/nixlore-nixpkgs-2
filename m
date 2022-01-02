From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Sun, 02 Jan 2022 17:58:15 +0000
Message-ID: <152733.rc777238142@nixpkgs.nixlore.dev>
In-Reply-To: <152733.rc777212745@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev> <152733.rc777212745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#discussion_r777238142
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

At least with simple calls to `addToSearchPath` it's very clear what's happening, but when i see some kind of `concatMapStringsSep` it's not immediately clear what's happening. I don't really see the benefit.
