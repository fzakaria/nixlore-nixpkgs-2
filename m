From: "maaslalani" <maaslalani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revive: init at 1.2.1
Date: Thu, 30 Jun 2022 01:44:57 +0000
Message-ID: <176812.rc910535111@nixpkgs.nixlore.dev>
In-Reply-To: <176812.rc909617826@nixpkgs.nixlore.dev>
References: <176812@nixpkgs.nixlore.dev> <176812.rc909617826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176812#discussion_r910535111
X-GitHub-Login: maaslalani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/revive/default.nix b/pkgs/development/tools/revive/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    "-X github.com/mgechev/revive/cli.version=${version}"
> +    "-X github.com/mgechev/revive/cli.builtBy=nix"
> +  ];
> +
> +  # ldflags based on metadata from git and source
> +  preBuild = ''
> +    ldflags+=" -X github.com/mgechev/revive/cli.commit=$(cat COMMIT)"
> +    ldflags+=" -X github.com/mgechev/revive/cli.date=$(date -u +%Y-%m-%dT%H:%MZ)"

Done! Thank you!
