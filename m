From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Sat, 04 Jun 2022 16:59:30 +0000
Message-ID: <175919.rc889594602@nixpkgs.nixlore.dev>
In-Reply-To: <175919.rc888841411@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.rc888841411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r889594602
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/healthchecks/default.nix b/pkgs/servers/web-apps/healthchecks/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +      cronsim
> +      segno
> +      cryptography
> +    ];
> +
> +    installPhase = ''
> +      mkdir -p $out/opt/healthchecks
> +      cp -r . $out/opt/healthchecks

Things that are only presented to nginx sometimes also put files under plain $out for simplicity. We could use share but opt is fine I guess.
