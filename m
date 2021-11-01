From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyclip: init at 0.5.4
Date: Mon, 01 Nov 2021 20:31:12 +0000
Message-ID: <144031.rc740509838@nixpkgs.nixlore.dev>
In-Reply-To: <144031.rc740197339@nixpkgs.nixlore.dev>
References: <144031@nixpkgs.nixlore.dev> <144031.rc740197339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144031#discussion_r740509838
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyclip/default.nix b/pkgs/development/python-modules/pyclip/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sed -i 's@docs/README.md@README.md@g' setup.py
> +  '';
> +
> +  checkInputs = [ pytest ] ++ lib.optionals stdenv.isLinux [ xclip xvfb-run ];
> +
> +  checkPhase = ''
> +    ${lib.optionalString stdenv.isLinux "xvfb-run -s '-screen 0 800x600x24'"} pytest tests
> +  '';

I think setting it up in preCheck might actually be nicer. We don't need to tear it down, that should be done automatically.

Anyway not that important right now.
