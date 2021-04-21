From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Wed, 21 Apr 2021 00:07:29 +0000
Message-ID: <120009.rc617112746@nixpkgs.nixlore.dev>
In-Reply-To: <120009.patch.cdc750d79733@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.patch.cdc750d79733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r617112746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scancode-toolkit/default.nix b/pkgs/development/python-modules/scancode-toolkit/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +  # Python 3, so it's "fine" to leave dparse2 unpackaged and use the "normal"
> +  # version
> +  # * ftfy was pinned for similar reasons (to support Python 2), but rather than
> +  # packaging an older version, I figured it would be better to remove the
> +  # erroneous (at least for our usage) version bound
> +  preBuild = ''
> +    sed 's@dparse2@dparse@' -i setup.cfg
> +    sed 's@ftfy <.*@ftfy@' -i setup.cfg

Can we use subsituteInPlace here?
