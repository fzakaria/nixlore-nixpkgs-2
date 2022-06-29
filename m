From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revive: init at 1.2.1
Date: Wed, 29 Jun 2022 13:14:47 +0000
Message-ID: <176812.rc909617826@nixpkgs.nixlore.dev>
In-Reply-To: <176812.patch.1321d086fa38@nixpkgs.nixlore.dev>
References: <176812@nixpkgs.nixlore.dev> <176812.patch.1321d086fa38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176812#discussion_r909617826
X-GitHub-Login: 06kellyjac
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

addressing https://github.com/NixOS/nixpkgs/pull/176812#discussion_r907858818

```suggestion
    ldflags+=" -X 'github.com/mgechev/revive/cli.date=$(cat SOURCE_DATE_EPOCH)'"
```

should solve the spaces issues, the single quotes in double quotes wont cause issues for the `$()`

```
λ echo " -X 'github.com/mgechev/revive/cli.date=$(date -u '+%Y-%m-%d %H:%M UTC')'"
 -X 'github.com/mgechev/revive/cli.date=2022-06-29 13:13 UTC'
```

(remember to update the sha)
